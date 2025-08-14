import 'package:flutter/material.dart';

import 'roboto_font.dart';

class FontStyleSet {
  final double size;
  final Color color;
  late final TextStyle regular;
  late final TextStyle semiBold;
  late final TextStyle bold;
  late final TextStyle extraBold;

  FontStyleSet(this.size, this.color) {
    regular = RobotoFont.getAppFont(
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: color,
    );
    semiBold = RobotoFont.getAppFont(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
    );
    bold = RobotoFont.getAppFont(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
    extraBold = RobotoFont.getAppFont(
      fontSize: size,
      fontWeight: FontWeight.w800,
      color: color,
    );
  }
}
