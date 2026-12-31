import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quantumdag_mobile/app_providers.dart';
import 'package:quantumdag_mobile/screens/privacy_overlay.dart';
import 'package:quantumdag_mobile/themes/qdag_dark_theme.dart';

void main() {
  for (final width in [320.0, 360.0, 600.0]) {
    testWidgets('the title is one centered line at $width', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = Size(width, 806);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(ProviderScope(
        overrides: [themeProvider.overrideWithValue(QdagDarkTheme())],
        child: const MaterialApp(home: PrivacyOverlay()),
      ));

      final title = find.text('QUANTUMDAG MOBILE');
      final rect = tester.getRect(title);
      // Centered but for the space after the last letter.
      expect(rect.center.dx, closeTo(width / 2, 2));
      expect(rect.left, greaterThanOrEqualTo(24));
      expect(rect.height, lessThan(60));
      expect(tester.takeException(), isNull);
    });
  }
}
