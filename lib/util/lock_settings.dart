import 'vault.dart';

class LockSettings {
  static const _qdag_lock = 'qdag_lock_dev';
  static const _qdag_autolock = 'qdag_autolock_dev';

  static const _true = 'true';
  static const _false = 'false';

  final Vault vault;
  LockSettings(this.vault);

  Future<void> setLock(bool value) =>
      vault.set(_qdag_lock, value ? _true : _false);

  Future<bool> getLock() async =>
      (await vault.get(_qdag_lock) ?? _true) == _true;

  Future<void> setAutoLock(bool value) =>
      vault.set(_qdag_autolock, value ? _true : _false);

  Future<bool> getAutoLock() async =>
      (await vault.get(_qdag_autolock) ?? _true) == _true;
}
