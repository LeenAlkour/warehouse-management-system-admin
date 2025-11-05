import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../strings/colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final Color color;
  final bool isNumeric;

  const CustomTextField({super.key, required this.controller, required this.color,  this.isNumeric=false});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextFormField(cursorColor: colorApp,
        inputFormatters: isNumeric
            ? <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly]
            : null,
        controller: controller,

        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 4),

          // إطار دائري وألوان مخصصة
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color:color, width: 1.0),
            borderRadius: BorderRadius.circular(6.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: color, width: 1.0),
            borderRadius: BorderRadius.circular(6.0),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: color, width: 1.0),
            borderRadius: BorderRadius.circular(6.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: color, width: 1.0),
            borderRadius: BorderRadius.circular(6.0),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'هذا الحقل مطلوب ';
          }
          return null;
        },
      ),
    );
  }
}
