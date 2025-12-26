import 'package:flutter/material.dart';

class PriorityIndicator extends StatelessWidget {
  final Color color;
  const PriorityIndicator({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}