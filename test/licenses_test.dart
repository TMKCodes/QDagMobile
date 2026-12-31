import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/app_providers.dart';
import 'package:quantumdag_mobile/l10n/app_localizations.dart';
import 'package:quantumdag_mobile/licenses/app_licenses.dart';
import 'package:quantumdag_mobile/licenses/licenses_sheet.dart';
import 'package:quantumdag_mobile/licenses/package_licenses.dart';
import 'package:quantumdag_mobile/themes/qdag_dark_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (platform, name, kind) in [
    (TargetPlatform.android, 'AndroidX', 'Apache 2.0'),
    (TargetPlatform.android, 'Apache Tika', 'Apache 2.0'),
    (TargetPlatform.android, 'Protocol Buffers', 'BSD 3-Clause'),
    (TargetPlatform.android, 'SLF4J', 'MIT'),
    (TargetPlatform.iOS, 'SDWebImage', 'MIT'),
    (TargetPlatform.windows, 'bip340', 'MIT'),
    (TargetPlatform.windows, 'kaspad', 'ISC'),
    (TargetPlatform.windows, 'Comfortaa (font)', 'OFL 1.1'),
    (TargetPlatform.windows, 'Roboto Mono (font)', 'Apache 2.0'),
  ]) {
    test('$name in the ${platform.name} app is under $kind', () async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final packages = await packageLicenses(appLicenses());
      expect(packages.singleWhere((p) => p.name == name).kinds, [kind]);
      // Only what this platform's app has.
      expect(packages.any((p) => p.name == 'AndroidX'),
          platform == TargetPlatform.android);
      expect(packages.any((p) => p.name == 'SDWebImage'),
          platform == TargetPlatform.iOS);
      for (final package in packages) {
        expect(package.kinds, hasLength(package.name.startsWith('AppIcons') ? 0 : 1),
            reason: package.name);
      }
    });
  }

  test('every font of the app has a license', () async {
    final packages = await packageLicenses(appLicenses());
    final names = {
      for (final p in packages)
        if (p.name.endsWith(' (font)'))
          p.name.replaceAll(' (font)', '').replaceAll(' ', ''),
    };
    final families = RegExp(r'- family: (\w+)')
        .allMatches(File('pubspec.yaml').readAsStringSync())
        .map((match) => match[1]!)
        .toSet();
    expect(names, families);
  });

  test('packages are listed once, this app first', () async {
    final packages = await packageLicenses(Stream.fromIterable(const [
      LicenseEntryWithLineBreaks(['b', 'A'], 'Apache License'),
      LicenseEntryWithLineBreaks(['b'], 'Something else'),
      LicenseEntryWithLineBreaks([kAppPackage], 'Something'),
    ]));
    expect(packages.map((p) => p.name), [kAppPackage, 'A', 'b']);
    expect(packages.last.entries, hasLength(2));
    expect(packages.last.kinds, ['Apache 2.0']);
    expect(packages.first.kinds, isEmpty);
  });

  testWidgets('a package opens its license', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);
    LicenseRegistry.reset();
    addTearDown(LicenseRegistry.reset);
    LicenseRegistry.addLicense(() => Stream.fromIterable(const [
          LicenseEntryWithLineBreaks(
              ['some_package'], 'Apache License\n\nThe whole text'),
        ]));
    await tester.pumpWidget(ProviderScope(
      overrides: [themeProvider.overrideWithValue(QdagDarkTheme())],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: LicensesSheet()),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Apache 2.0'), findsOneWidget);
    await tester.tap(find.text('some_package'));
    await tester.pumpAndSettle();
    expect(find.text('The whole text'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
