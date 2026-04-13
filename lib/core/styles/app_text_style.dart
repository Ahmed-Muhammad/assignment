import 'package:flutter/material.dart';

abstract final class AppFontFamily {
  static const String bricolageGrotesque = 'BricolageGrotesque';
}

TextStyle regularStyle({
  double fontSize = 14,
  Color color = Colors.black,
  String? fontFamily,
  double? height,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.w400,
    color: color,
    fontFamily: fontFamily ?? AppFontFamily.bricolageGrotesque,
    height: height,
  );
}

TextStyle mediumStyle({
  double fontSize = 14,
  Color color = Colors.black,
  String? fontFamily,
  double? height,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.w500,
    color: color,
    fontFamily: fontFamily ?? AppFontFamily.bricolageGrotesque,
    height: height,
  );
}

TextStyle semiBoldStyle({
  double fontSize = 14,
  Color color = Colors.black,
  String? fontFamily,
  double? height,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.w600,
    color: color,
    fontFamily: fontFamily ?? AppFontFamily.bricolageGrotesque,
    height: height,
  );
}

TextStyle boldStyle({
  double fontSize = 14,
  Color color = Colors.black,
  String? fontFamily,
  double? height,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
    color: color,
    fontFamily: fontFamily ?? AppFontFamily.bricolageGrotesque,
    height: height,
  );
}
