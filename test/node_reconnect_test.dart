import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/core/core_providers.dart';

void main() {
  test('reconnect attempts back off from 5 seconds to a minute', () {
    final delays = List.generate(7, (i) => nodeReconnectDelay(i).inSeconds);
    expect(delays, [5, 10, 20, 40, 60, 60, 60]);
  });

  test('a node without peers is current while its chain is', () {
    final now = DateTime(2026, 12, 26, 20);
    bool current(bool reportsSynced, Duration behind) => nodeIsCurrent(
          reportsSynced: reportsSynced,
          chainTime: now.subtract(behind),
          now: now,
        );
    expect(current(false, const Duration(seconds: 15)), isTrue);
    expect(current(false, const Duration(hours: 1)), isFalse);
    // A quiet network can be older; its nodes know better.
    expect(current(true, const Duration(hours: 1)), isTrue);
  });

  group('a quiet node connection', () {
    bool broken(int? node, int delivered, int? previous) =>
        nodeConnectionBroken(
          nodeScore: node == null ? null : BigInt.from(node),
          deliveredScore: BigInt.from(delivered),
          previousCheckScore: previous == null ? null : BigInt.from(previous),
        );

    test('is broken when the node does not answer', () {
      expect(broken(null, 100, null), isTrue);
    });

    test('is fine while the chain does not move', () {
      expect(broken(100, 100, null), isFalse);
      expect(broken(100, 100, 100), isFalse);
    });

    test('gets a second look when the delivered score may be stale', () {
      // Right after start the delivered score is the last session's.
      expect(broken(500, 100, null), isFalse);
    });

    test('is broken when the chain moved on between checks unannounced', () {
      expect(broken(510, 100, 500), isTrue);
    });

    test('is fine when a notification caught up between checks', () {
      expect(broken(510, 510, 500), isFalse);
    });
  });
}
