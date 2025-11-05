import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

final double radius=10;
final double generaleFontSize=12;
final double titleFontSize=18;
final double subTitleFontSize=14;



final Color borderColor=Color(0xFFB7B8B8);
final Color backColorApp=Color(0xFFEFEFEF);
final Color colorApp=Color(0xff148794);
final ColorScheme myColorScheme = ColorScheme.light(
  primary: Color(0xff148794),       // اللون الأساسي
  secondary: Color(0xff148794),     // اللون الثانوي (اختياري)
  surface: Colors.white,            // خلفية العناصر
  background: Colors.white,         // خلفية الصفحة
  error: Colors.red,                // لون الأخطاء
  onPrimary: Colors.white,          // لون النص فوق primary
  onSecondary: Colors.white,        // لون النص فوق secondary
);