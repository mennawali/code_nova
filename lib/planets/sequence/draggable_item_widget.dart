// lib/sequence_planet/widgets/draggable_item_widget.dart

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class DraggableItemWidget extends StatelessWidget {
  final String text;
  final String id;

  const DraggableItemWidget({
    Key? key,
    required this.text,
    required this.id,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Draggable<String>(
      data: text,
      feedback: Material(
        color: Colors.transparent,
        child: _buildContainer(opacity: 0.8),
      ),
      childWhenDragging: _buildContainer(opacity: 0.3),
      child: _buildContainer(),
    );
  }

  Widget _buildContainer({double opacity = 1.0}) {
    return Container(
      width: 85,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.container_sequence.withValues(alpha:opacity),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.secondary,
            fontFamily: "Fredoka",
            fontSize: 15,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}