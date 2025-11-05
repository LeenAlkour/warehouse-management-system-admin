import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/responsive_padding.dart';

class BorderWithName extends StatelessWidget {
  final String name;
  final Widget child;
  final double width;
  final bool edit;
  final onPressed;

  const BorderWithName({
    this.edit=false,
this.onPressed,
    super.key,
    required this.name,
    required this.child,  this.width=1,
  });
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Directionality(textDirection: TextDirection.rtl,
      child: ResponsivePadding(
        percentage: 0.01,
        child: Container(
          width: screenWidth *width,

          decoration: BoxDecoration(
            border: BoxBorder.all(color: borderColor),

            borderRadius: BorderRadius.circular(radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ResponsivePadding(
                percentage: 0.01,
                child: Row(
                  children: [

                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: subTitleFontSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                   if(edit) IconButton(onPressed: onPressed, icon: Icon(Icons.edit)),
                  ],
                ),
              ),
              Divider(color: borderColor),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
