import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/app_icons.dart';
import 'package:quantumdag_mobile/app_providers.dart';
import 'package:quantumdag_mobile/l10n/app_localizations.dart';
import 'package:quantumdag_mobile/screens/lock_screen.dart';
import 'package:quantumdag_mobile/themes/themes.dart';
import 'package:quantumdag_mobile/widgets/pin_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  late SharedPreferences prefs;

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({'qdag_pin': '123456'});
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  Widget app(Widget home) => ProviderScope(
        overrides: [
          themeProvider.overrideWithValue(QdagDarkTheme()),
          sharedPrefsProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: home,
        ),
      );

  Future<void> type(WidgetTester tester, String pin) async {
    for (final digit in pin.split('')) {
      await tester.sendKeyEvent(
        LogicalKeyboardKey(digit.codeUnitAt(0)),
        character: digit,
      );
    }
    await tester.pump();
  }

  testWidgets('a PIN can be typed on a keyboard', (tester) async {
    tester.view.physicalSize = const Size(480, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    bool? result;
    await tester.pumpWidget(app(Builder(
      builder: (context) => TextButton(
        onPressed: () async => result = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => PinScreen(
              PinOverlayType.ENTER_PIN,
              expectedPin: '123456',
              l10n: l10n,
            ),
          ),
        ),
        child: const Text('open'),
      ),
    )));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await type(tester, '129');
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(find.byIcon(AppIcons.dotfilled), findsNWidgets(2));

    // The digit after the last one must not count.
    await type(tester, '34567');
    await tester.pumpAndSettle();
    expect(result, true);
  });

  testWidgets('a lock screen without the focus still asks for the PIN',
      (tester) async {
    tester.view.physicalSize = const Size(480, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    addTearDown(() => tester.binding
        .handleAppLifecycleStateChanged(AppLifecycleState.resumed));

    await tester.pumpWidget(app(const LockScreen()));
    await tester.pumpAndSettle();
    expect(find.byType(PinScreen), findsOneWidget);
    expect(find.text(l10n.tooManyFailedAttempts), findsNothing);
  });
}
