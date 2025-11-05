import 'package:flutter/material.dart';
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double percentage;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.percentage = 0.02,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(MediaQuery.of(context).size.height * percentage),
      child: child,
    );
  }
}