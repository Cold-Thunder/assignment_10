import 'dart:ui';

import 'package:flutter/cupertino.dart';

class AppStyles {
  // colors
  static Color transparent = Color(0x00000000);
  static Color white = Color(0xFFFFFFFF);
  static Color black = Color(0xFF000000);
  static Color backgroundColor = Color(0xFFE8F5EE);
  static Color blueCFF = Color.fromARGB(255, 129, 189, 250);
  static Color purple0FD = Color.fromARGB(255, 189, 169, 243);

  static LinearGradient backgroundGradient = LinearGradient(
    colors: [
      AppStyles.blueCFF,
      AppStyles.purple0FD
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}