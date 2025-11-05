import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/responsive_padding.dart';
import '../../../../core/widgets/responsive_sized_box.dart';

class DottedBorderImageChoose extends StatefulWidget {
  var onPressed;
  DottedBorderImageChoose({super.key, required this.onPressed});

  @override
  State<DottedBorderImageChoose> createState() =>
      _DottedBorderImageChooseState();
}

class _DottedBorderImageChooseState extends State<DottedBorderImageChoose> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizedBox(
      widthPercent: 0.1,
      heightPercent: 0.2,
      child: DottedBorder(
        options: RectDottedBorderOptions(dashPattern: [4, 5], color: colorApp),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(Icons.image_outlined, color: colorApp, size: 50),
              ResponsiveSizedBox(heightPercent: 0.01),
              TextButton(
                onPressed: widget.onPressed,
                child: Text(
                  "انقر لاختيار صورة ",
                  style: TextStyle(color: colorApp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
