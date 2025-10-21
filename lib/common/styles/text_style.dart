import 'package:firebase_3_5/utils/keys/typography.dart';
import 'package:flutter/material.dart';

TextStyle textStyle({
  String? fontFamily,
  double fontSize = 16,
  Color? color,
}) =>
    TextStyle(
      fontFamily: fontFamily ?? Typographys.regular,
      fontSize: fontSize,
      color: color ?? const Color(0xFF424242),
    );
