import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/util/secure_screen.dart';

class _Phrase extends HookWidget {
  const _Phrase({super.key});

  @override
  Widget build(BuildContext context) {
    useSecureScreen();
    return const SizedBox();
  }
}

void main() {
  testWidgets('the screen is secure until the last phrase widget is gone',
      (tester) async {
    final calls = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('org.quantumdag.mobile/screen'),
      (call) async {
        calls.add(call.arguments);
        return null;
      },
    );

    const first = _Phrase(key: ValueKey(1));
    const second = _Phrase(key: ValueKey(2));
    await tester.pumpWidget(const Column(children: [first]));
    expect(calls, [true]);
    await tester.pumpWidget(const Column(children: [first, second]));
    await tester.pumpWidget(const Column(children: [second]));
    expect(calls, [true]);
    await tester.pumpWidget(const Column());
    expect(calls, [true, false]);
  });
}
