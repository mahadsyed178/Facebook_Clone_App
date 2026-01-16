import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class CustomDivider extends StatelessWidget {
  final double thickness;
  final double indent;
  final double endIndent;
  final Color color;
  const CustomDivider({
    this.thickness= 20.0,
    this.color = Colors.grey,
    required this.endIndent,
    this.indent =0.0,

    super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color,
      thickness: thickness,
      endIndent: 0.0,
      indent: indent,

    );
  }
}

