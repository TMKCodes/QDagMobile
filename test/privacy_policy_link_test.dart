import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/app_constants.dart';
import 'package:quantumdag_mobile/app_providers.dart';
import 'package:quantumdag_mobile/intro/intro_welcome.dart';
import 'package:quantumdag_mobile/l10n/app_localizations.dart';
import 'package:quantumdag_mobile/node_settings/node_types.dart';
import 'package:quantumdag_mobile/themes/qdag_dark_theme.dart';

void main() {
  for (final size in const [Size(360, 640), Size(390, 844)]) {
    testWidgets('the welcome screen opens the privacy policy at $size',
        (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size;
      addTearDown(tester.view.reset);
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final opened = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
          (call) async {
        opened.add((call.arguments as Map)['url'] as String);
        return true;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null));

      await tester.pumpWidget(ProviderScope(
        overrides: [
          themeProvider.overrideWithValue(QdagDarkTheme()),
          qdagNodeConfigProvider.overrideWithValue(
              ActiveNodeConfig(config: testnetNodeConfig)),
          qdagNodeOptionsProvider
              .overrideWithValue(const NodeConfigSettings().options),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: IntroWelcome(),
        ),
      ));
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Privacy Policy'));
      await tester.pump();
      expect(opened, [kPrivacyPolicyUrl]);
    });
  }
}
