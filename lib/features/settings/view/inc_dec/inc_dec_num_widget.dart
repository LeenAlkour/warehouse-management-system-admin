import 'package:flutter/material.dart';
import 'package:admin/core/widgets/responsive_padding.dart';

class IncDecNumWidget extends StatefulWidget {
  final bool edit;
  final dynamic initialValue;
  final Function(dynamic)? onChanged;

  const IncDecNumWidget({
    super.key,
    required this.edit,
    this.initialValue = 1,
    this.onChanged,
  });

  @override
  State<IncDecNumWidget> createState() => _IncDecNumWidgetState();
}

class _IncDecNumWidgetState extends State<IncDecNumWidget> {
  late dynamic value;

  @override
  void initState() {
    super.initState();
    value = widget.initialValue;
  }

  void increment() {
    setState(() {
      value++;
    });
    widget.onChanged?.call(value);
  }
  @override
  void didUpdateWidget(covariant IncDecNumWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue) {
      value = widget.initialValue;
    }
  }
  void decrement() {
    setState(() {
      if (value > 0) value--;
    });
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.09,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  if (widget.edit)
                    GestureDetector(
                      onTap: increment,
                      child: const Icon(Icons.arrow_drop_up, size: 25),
                    ),
                  if (widget.edit)
                    GestureDetector(
                      onTap: decrement,
                      child: const Icon(Icons.arrow_drop_down, size: 25),
                    ),
                ],
              ),
              ResponsivePadding(
                child: Text(value.toString()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
