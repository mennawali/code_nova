
import 'package:code_nova/planets/sequence/sequence_data.dart';
import 'package:flutter/material.dart';


import 'draggable_item_widget.dart';
import 'drop_zone_widget.dart';

class SequenceSection extends StatelessWidget {
  final SequenceChallenge challenge;
  final List<String> droppedItems;
  final bool isCorrect;
  final bool isSubmitted;
  final Function(String) onItemDropped;
  final Function(int) onItemRemoved;

  const SequenceSection({
    Key? key,
    required this.challenge,
    required this.droppedItems,
    required this.isCorrect,
    required this.isSubmitted,
    required this.onItemDropped,
    required this.onItemRemoved,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Drop Zone
        DropZoneWidget(
          droppedItems: droppedItems,
          zoneNumber: challenge.id,
          isCorrect: isCorrect,
          isSubmitted: isSubmitted,
          onAccept: onItemDropped,
          onRemoveItem: onItemRemoved,
        ),

        // Draggable Items
        Padding(
          padding: const EdgeInsets.only(top: 15.0),
          child: Center(
            child: Wrap(
              spacing: 20,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: challenge.items
                  .map((item) => DraggableItemWidget(
                text: item.text,
                id: item.id,
              ))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}