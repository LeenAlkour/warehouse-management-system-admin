import 'package:flutter/material.dart';

import '../../../../core/strings/colors.dart';

class SwitchWidget extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const SwitchWidget({super.key, required this.value, required this.onChanged});

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  @override
  Widget build(BuildContext context) {

    return   SwitchTheme(
      data: SwitchThemeData(
        trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return borderColor;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.blue.withOpacity(0.5);
          }
          return Colors.transparent;
        }),
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.blue;
          }
          return Colors.grey;
        }),
      ),
      child:     Switch(
        inactiveThumbColor: borderColor,
        inactiveTrackColor: Colors.transparent,
        value: widget.value,
        onChanged: widget.onChanged

        ,
        activeColor: Colors.blue,
      ),);
  }
}
