import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'base_theme.dart';

class QdagDarkTheme extends BaseTheme {
  static const indigo = Color(0xFF8297FF);

  static const sky = Color(0xFF38BDF8);

  static const gold = Color(0xFFFFC83D);

  static const nightLight = Color(0xFF1B2045);
  static const night = Color(0xFF10132E);

  static const nightLightest = Color(0xFF2A3063);

  static const white = Color(0xffffffff);

  static const black = Color(0xff000000);

  bool isLightTheme = false;

  Color primary = indigo;
  Color primary60 = indigo.withOpacitySafe(0.6);
  Color primary45 = indigo.withOpacitySafe(0.45);
  Color primary30 = indigo.withOpacitySafe(0.3);
  Color primary20 = indigo.withOpacitySafe(0.2);
  Color primary15 = indigo.withOpacitySafe(0.15);
  Color primary10 = indigo.withOpacitySafe(0.1);

  Color success = sky;
  Color success60 = sky.withOpacitySafe(0.6);
  Color success30 = sky.withOpacitySafe(0.3);
  Color success15 = sky.withOpacitySafe(0.15);

  Color successDark = gold;
  Color successDark30 = gold.withOpacitySafe(0.3);

  Color background = nightLight;
  Color background40 = nightLight.withOpacitySafe(0.4);
  Color background00 = nightLight.withOpacitySafe(0.0);

  Color backgroundDark = night;
  Color backgroundDark00 = night.withOpacitySafe(0.0);

  Color backgroundDarkest = nightLightest;

  Color text = white.withOpacitySafe(0.9);
  Color text60 = white.withOpacitySafe(0.6);
  Color text45 = white.withOpacitySafe(0.45);
  Color text30 = white.withOpacitySafe(0.3);
  Color text20 = white.withOpacitySafe(0.2);
  Color text15 = white.withOpacitySafe(0.15);
  Color text10 = white.withOpacitySafe(0.1);
  Color text05 = white.withOpacitySafe(0.05);
  Color text03 = white.withOpacitySafe(0.03);

  Color overlay20 = black.withOpacitySafe(0.2);
  Color overlay30 = black.withOpacitySafe(0.3);
  Color overlay50 = black.withOpacitySafe(0.5);
  Color overlay70 = black.withOpacitySafe(0.7);
  Color overlay80 = black.withOpacitySafe(0.8);
  Color overlay85 = black.withOpacitySafe(0.85);
  Color overlay90 = black.withOpacitySafe(0.9);

  Color barrier = black.withOpacitySafe(0.7);
  Color barrierWeaker = black.withOpacitySafe(0.4);
  Color barrierWeakest = black.withOpacitySafe(0.3);
  Color barrierStronger = black.withOpacitySafe(0.85);

  Color animationOverlayMedium = black.withOpacitySafe(0.7);
  Color animationOverlayStrong = black.withOpacitySafe(0.85);

  //Brightness brightness = Brightness.dark;
  SystemUiOverlayStyle systemOverlayStyle = SystemUiOverlayStyle.light;
  SystemUiOverlayStyle statusBar =
      SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent);

  BoxShadow boxShadow = BoxShadow(color: Colors.transparent);
  BoxShadow boxShadowButton = BoxShadow(color: Colors.transparent);
}
