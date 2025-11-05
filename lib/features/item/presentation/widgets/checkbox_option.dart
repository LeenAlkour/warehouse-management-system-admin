import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget buildCheckboxOption({
  required String label,
  required bool value,
  required ValueChanged<bool?> onChanged,
}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label, style: TextStyle(fontSize: 12)),
      SizedBox(width: 4),
      Checkbox(
        value: value,
        onChanged: onChanged,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
    ],
  );
}