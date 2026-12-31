import 'dart:math';

import 'package:flutter/material.dart';

/// The logo at 40% of the screen's width, but no wider than it looks good in a
/// wide window. It also shrinks to fit the height it is given.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: min(MediaQuery.sizeOf(context).width * 0.4, 200),
      child: Image.asset('assets/qdag.png', fit: BoxFit.contain),
    );
  }
}
