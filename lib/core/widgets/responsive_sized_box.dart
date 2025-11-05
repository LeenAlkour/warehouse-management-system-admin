import 'package:flutter/material.dart';

class ResponsiveSizedBox extends StatelessWidget {
  final double widthPercent; // نسبة العرض (مثال: 0.02 لـ 2%)
  final double heightPercent; // نسبة الارتفاع (اختياري)
  final Widget? child; // عنصر ابن (اختياري)

  const ResponsiveSizedBox({
    super.key,
    this.widthPercent = 0, // افتراضيًا 0 (لا يؤثر على العرض)
    this.heightPercent = 0, // افتراضيًا 0 (لا يؤثر على الارتفاع)
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      width: widthPercent > 0 ? screenWidth * widthPercent : null,
      height: heightPercent > 0 ? screenHeight * heightPercent : null,
      child: child,
    );
  }
}