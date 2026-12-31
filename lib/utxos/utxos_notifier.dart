import 'dart:async';

import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:logger/logger.dart';

import '../database/boxes.dart';
import '../qdag/grpc/rpc.pb.dart';
import '../qdag/qdag.dart';
import '../util/safe_change_notifier.dart';

String _outpointKey(Outpoint outpoint) =>
    '${outpoint.transactionId}:${outpoint.index}';

String _utxoKey(Utxo utxo) => _outpointKey(utxo.outpoint);

/// The wallet's coins, kept in step with the node.
///
/// The node's UtxosChanged notifications name every coin added and removed,
/// so they are applied as they come. A full fetch of an address's coins,
/// which for a wallet of tens of thousands of coins is megabytes, is only
/// made when the balances show the coins have drifted, or when asked for.
/// Either way only the coins that changed are written to the box.
class UtxosNotifier extends SafeChangeNotifier {
  final TypedBox<Utxo> _utxoBox;
  final QdagClient client;
  final Logger log;

  // address -> outpoint key -> coin
  final _utxosByAddress = <String, Map<String, Utxo>>{};
  final _balancesByAddress = <String, BigInt>{};
  final _utxosByKey = <String, Utxo>{};

  DateTime? _lastRefreshTime;
  final Duration refreshInterval;

  // A full refresh in progress, and the coins changed by notifications while
  // it fetched, which its older snapshot must not undo.
  Future<void>? _refreshing;
  final _changedWhileRefreshing = <String>{};

  // Balances drift from the coins for a moment whenever a balance update
  // arrives before the matching UtxosChanged notification; only a mismatch
  // that outlives this delay is fixed with a full refresh.
  final Duration balanceCheckDelay;
  Timer? _balanceCheck;

  // After a failed fetch the next one waits longer each time, up to a minute.
  int _failures = 0;
  Duration get _retryDelay {
    final delay = balanceCheckDelay * (1 << _failures.clamp(0, 6));
    return delay < refreshInterval ? delay : refreshInterval;
  }

  // Coins of transactions just submitted, until when. The node lists a coin
  // as unspent until the transaction is accepted, but refuses to spend it
  // twice.
  static const _holdBackTime = Duration(minutes: 2);
  final _heldBack = <String, DateTime>{};

  /// Marks coins as used by a submitted transaction, so that merging does not
  /// pick them again before the node has accepted it.
  void holdBack(Iterable<Outpoint> outpoints) {
    final now = DateTime.now();
    _heldBack.removeWhere((_, until) => !until.isAfter(now));
    for (final outpoint in outpoints) {
      _heldBack[_outpointKey(outpoint)] = now.add(_holdBackTime);
    }
  }

  bool isHeldBack(Utxo utxo) =>
      _heldBack[_utxoKey(utxo)]?.isAfter(DateTime.now()) ?? false;

  IMap<String, BigInt> _latestBalances = IMap();

  List<Utxo>? _utxoList;
  List<Utxo> get utxoList => _utxoList ??= List.unmodifiable(
    _utxosByKey.values.toList()..sort(
      (a, b) => b.utxoEntry.blockDaaScore.compareTo(a.utxoEntry.blockDaaScore),
    ),
  );

  UtxosNotifier({
    required TypedBox<Utxo> utxoBox,
    required this.client,
    required this.log,
    this.balanceCheckDelay = const Duration(seconds: 10),
    this.refreshInterval = const Duration(minutes: 1),
  }) : _utxoBox = utxoBox {
    for (final utxo in _utxoBox.getAll().values) {
      _put(utxo);
    }
  }

  @override
  void dispose() {
    _balanceCheck?.cancel();
    super.dispose();
  }

  // Coins spent while the wallet was open. The node reports a coin spent
  // as soon as the spending transaction is accepted, often before the
  // history has that transaction, and before the explorer can tell its
  // inputs; without these, a send whose inputs only the wallet knows
  // stops looking like this wallet's.
  final _spentByKey = <String, Utxo>{};
  static const _maxSpent = 50000;

  /// Whether [outpoint] is, or while the wallet was open was, its coin.
  bool isWalletOutpoint(Outpoint outpoint) {
    final key = _outpointKey(outpoint);
    return _utxosByKey.containsKey(key) || _spentByKey.containsKey(key);
  }

  /// The wallet's coin at the outpoint, spent or not.
  Utxo? utxoFor(String txId, int index) {
    final key = '$txId:$index';
    return _utxosByKey[key] ?? _spentByKey[key];
  }

  void _rememberSpent(String key, Utxo utxo) {
    _spentByKey[key] = utxo;
    if (_spentByKey.length > _maxSpent) {
      _spentByKey.remove(_spentByKey.keys.first);
    }
  }

  void _put(Utxo utxo) {
    final key = _utxoKey(utxo);
    final old = _utxosByKey[key];
    final amount =
        utxo.utxoEntry.amount - (old?.utxoEntry.amount ?? BigInt.zero);
    _utxosByKey[key] = utxo;
    _spentByKey.remove(key);
    _utxosByAddress.putIfAbsent(utxo.address, () => {})[key] = utxo;
    _balancesByAddress.update(
      utxo.address,
      (value) => value + amount,
      ifAbsent: () => amount,
    );
  }

  Utxo? _remove(String key) {
    final utxo = _utxosByKey.remove(key);
    if (utxo == null) {
      return null;
    }
    _utxosByAddress[utxo.address]?.remove(key);
    _rememberSpent(key, utxo);
    _balancesByAddress.update(
      utxo.address,
      (value) => value - utxo.utxoEntry.amount,
      ifAbsent: () => BigInt.zero,
    );
    return utxo;
  }

  /// Applies the coins a UtxosChanged notification added and removed.
  Future<void> applyChanges(UtxosChangedNotificationMessage message) async {
    final removed = <String>[];
    for (final entry in message.removed) {
      final key = '${entry.outpoint.transactionId}:${entry.outpoint.index}';
      if (_remove(key) != null) {
        removed.add(key);
      }
      if (_refreshing != null) _changedWhileRefreshing.add(key);
    }
    final added = <String, Utxo>{};
    for (final utxo in message.added.map(Utxo.fromRpc)) {
      final key = _utxoKey(utxo);
      _put(utxo);
      added[key] = utxo;
      if (_refreshing != null) _changedWhileRefreshing.add(key);
    }
    if (removed.isEmpty && added.isEmpty) {
      return;
    }

    _utxoList = null;
    notifyListeners();

    if (removed.isNotEmpty) {
      await _utxoBox.removeAll(removed);
    }
    if (added.isNotEmpty) {
      await _utxoBox.setAll(added);
    }
  }

  /// Fully refreshes the addresses whose node balance still differs from
  /// their coins a while after [balances] arrive.
  void refreshWithBalances({required IMap<String, BigInt> balances}) {
    _latestBalances = balances;
    if (_balanceCheck != null || _mismatchedAddresses().isEmpty) {
      return;
    }
    _scheduleBalanceCheck(balanceCheckDelay);
  }

  void _scheduleBalanceCheck(Duration delay) {
    _balanceCheck?.cancel();
    _balanceCheck = Timer(delay, () async {
      _balanceCheck = null;
      final addresses = _mismatchedAddresses();
      if (addresses.isEmpty || disposed) {
        return;
      }
      // Too soon after the last fetch: put it off instead of dropping it.
      if (_untilNextRefresh() case final wait when wait > Duration.zero) {
        _scheduleBalanceCheck(wait);
        return;
      }
      log.d('UTXOs - balances differ for $addresses');
      try {
        await refresh(addresses: addresses);
        _failures = 0;
      } catch (_) {
        _failures++;
        if (!disposed) {
          _scheduleBalanceCheck(_retryDelay);
        }
      }
    });
  }

  Duration _untilNextRefresh() {
    final last = _lastRefreshTime;
    return last == null
        ? Duration.zero
        : refreshInterval - DateTime.now().difference(last);
  }

  Set<String> _mismatchedAddresses() => {
    for (final MapEntry(key: address, value: balance)
        in _latestBalances.entries)
      if (balance != (_balancesByAddress[address] ?? BigInt.zero)) address,
  };

  /// Fetches every coin of [addresses] from the node. Unless [force]d, this
  /// is done at most once a minute; notifications keep the coins current in
  /// between.
  Future<void> refresh({
    required Iterable<String> addresses,
    bool force = false,
  }) async {
    if (!force && _untilNextRefresh() > Duration.zero) {
      return;
    }
    // One refresh at a time; a request during one runs after it.
    for (var running = _refreshing; running != null; running = _refreshing) {
      await running.catchError((_) {});
    }
    _lastRefreshTime = DateTime.now();

    final completer = Completer<void>();
    // Only a later refresh waits on this; the caller gets the error itself.
    _refreshing = completer.future..ignore();
    try {
      await _refresh(addresses.toSet());
      completer.complete();
      _setRefreshFailed(false);
    } catch (e, st) {
      log.e('UTXO refresh failed', error: e, stackTrace: st);
      completer.completeError(e, st);
      // Nothing was fetched, so the next request need not wait.
      _lastRefreshTime = null;
      _setRefreshFailed(true);
      rethrow;
    } finally {
      _refreshing = null;
      _changedWhileRefreshing.clear();
    }
  }

  /// Whether the last fetch of the coins from the node failed.
  bool get lastRefreshFailed => _lastRefreshFailed;
  bool _lastRefreshFailed = false;

  void _setRefreshFailed(bool failed) {
    if (_lastRefreshFailed != failed) {
      _lastRefreshFailed = failed;
      notifyListeners();
    }
  }

  Future<void> _refresh(Set<String> addresses) async {
    if (addresses.isEmpty) {
      return;
    }
    log.i('Starting UTXO refresh for ${addresses.length} addresses');

    final entries = await client.getUtxosByAddresses(addresses);
    final fetched = <String, Utxo>{
      for (final utxo in entries.map(Utxo.fromRpc)) _utxoKey(utxo): utxo,
    };

    final removed = <String>[];
    for (final address in addresses) {
      final keys = _utxosByAddress[address]?.keys.toList() ?? const [];
      for (final key in keys) {
        if (!fetched.containsKey(key) &&
            !_changedWhileRefreshing.contains(key)) {
          _remove(key);
          removed.add(key);
        }
      }
    }
    final added = <String, Utxo>{};
    for (final MapEntry(:key, value: utxo) in fetched.entries) {
      if (_changedWhileRefreshing.contains(key)) {
        continue;
      }
      final old = _utxosByKey[key];
      if (old == null ||
          old.utxoEntry.blockDaaScore != utxo.utxoEntry.blockDaaScore ||
          old.utxoEntry.amount != utxo.utxoEntry.amount) {
        _put(utxo);
        added[key] = utxo;
      }
    }

    if (removed.isNotEmpty || added.isNotEmpty) {
      _utxoList = null;
      notifyListeners();
      if (removed.isNotEmpty) {
        await _utxoBox.removeAll(removed);
      }
      if (added.isNotEmpty) {
        await _utxoBox.setAll(added);
      }
    }
    log.i(
      'UTXO refresh done: ${fetched.length} coins, '
      '${added.length} added or updated, ${removed.length} removed',
    );
  }
}
