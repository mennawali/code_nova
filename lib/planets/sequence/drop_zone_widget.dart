

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class DropZoneWidget extends StatelessWidget {
  final List<String> droppedItems;
  final int zoneNumber;
  final bool isCorrect;
  final bool isSubmitted;
  final Function(String) onAccept;
  final Function(int) onRemoveItem;

  const DropZoneWidget({
    Key? key,
    required this.droppedItems,
    required this.zoneNumber,
    required this.isCorrect,
    required this.isSubmitted,
    required this.onAccept,
    required this.onRemoveItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppColors.sequence;

    if (isSubmitted) {
      borderColor = isCorrect ? AppColors.right : AppColors.wrong;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: DragTarget<String>(
          onAccept: onAccept,
          onWillAccept: (data) => true,
          builder: (context, candidateData, rejectedData) {
            return Container(
              height: 90,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.sequence,
                border: Border.all(
                  color: candidateData.isNotEmpty
                      ? AppColors.secondary
                      : (isSubmitted ? borderColor : AppColors.sequence),
                  width: isSubmitted ? 3 : (candidateData.isNotEmpty ? 2 : 0),
                ),
              ),
              child: droppedItems.isEmpty
                  ? _buildEmptyState()
                  : _buildItemsList(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Text(
        'Drop here',
        style: TextStyle(
          color: AppColors.primary,
          fontFamily: "Fredoka",
          fontSize: 20,
        ),
      ),
    );
  }

  Widget _buildItemsList() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: droppedItems.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onLongPress: () => onRemoveItem(index),
              child: Container(
                width: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.container_sequence,
                ),
                child: Center(
                  child: Text(
                    droppedItems[index],
                    style: TextStyle(
                      color: AppColors.secondary,
                      fontFamily: "Fredoka",
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}