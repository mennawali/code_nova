import 'package:flutter/material.dart';
import '../../app_colors.dart';

// =========================================================================
// Activity 3: Number Stack Challenge
// =========================================================================
class NumberStackActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const NumberStackActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<NumberStackActivity> createState() => _NumberStackActivityState();
}

class _NumberStackActivityState extends State<NumberStackActivity> {
  List<int> numberStack = [];
  List<int> targetNumbers = [1, 2, 3];

  void pushNumber(int num) {
    setState(() {
      numberStack.add(num);
      if (numberStack.length == targetNumbers.length &&
          numberStack.toString() == targetNumbers.toString()) {
        widget.onComplete();
      }
    });
  }

  void popNumber() {
    setState(() {
      if (numberStack.isNotEmpty) numberStack.removeLast();
    });
  }

  Widget _numberButton(int num) {
    return ElevatedButton(
      onPressed: () => pushNumber(num),
      child: Text(
        num.toString(),
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: "Fredoka",
        ),
      ),
      style: ElevatedButton.styleFrom(minimumSize: Size(50, 40)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Stack numbers in order: 1 → 2 → 3',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 20),
        Container(
          width: 180,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary, width: 3),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              ...numberStack.asMap().entries.map((e) {
                return Positioned(
                  bottom: e.key * 50.0,
                  child: Container(
                    width: 120,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade300,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      e.value.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _numberButton(1),
            SizedBox(width: 10),
            _numberButton(2),
            SizedBox(width: 10),
            _numberButton(3),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: popNumber,
              child: Text('POP', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 4: Push and Pop in Order Challenge
// =========================================================================
class PushPopOrderActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const PushPopOrderActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<PushPopOrderActivity> createState() => _PushPopOrderActivityState();
}

class _PushPopOrderActivityState extends State<PushPopOrderActivity> {
  List<String> itemStack = [];
  List<String> poppedItems = [];
  List<String> availableItems = ['A', 'B', 'C', 'D'];
  List<String> targetPopOrder = ['D', 'C', 'B'];

  String message = 'Push items, then pop them in order: D → C → B';
  bool isComplete = false;

  void pushItem(String item) {
    setState(() {
      itemStack.add(item);
      message = '✅ PUSHED: $item';
    });
  }

  void popItem() {
    if (itemStack.isNotEmpty) {
      final popped = itemStack.removeLast();
      setState(() {
        poppedItems.add(popped);
        message = '✅ POPPED: $popped';

        // Check if completed correctly
        if (poppedItems.length == targetPopOrder.length) {
          if (poppedItems.toString() == targetPopOrder.toString()) {
            isComplete = true;
            message = '🎉 Perfect! You popped in correct order!';
            widget.onComplete();
          } else {
            message = '❌ Wrong order! Try again.';
            Future.delayed(Duration(seconds: 2), () {
              setState(() {
                itemStack.clear();
                poppedItems.clear();
                message = 'Push items, then pop them in order: D → C → B';
              });
            });
          }
        }
      });
    } else {
      setState(() {
        message = '❌ Stack is empty!';
      });
    }
  }

  void reset() {
    setState(() {
      itemStack.clear();
      poppedItems.clear();
      isComplete = false;
      message = 'Push items, then pop them in order: D → C → B';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Push items, then POP in order: D → C → B',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            message,
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 14,
              fontFamily: "Fredoka",
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Stack visualization
            Column(
              children: [
                Text(
                  'Stack',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "Fredoka",
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: 120,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColors.primary, width: 3),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(width: 120, height: 5, color: AppColors.primary),
                      ),
                      ...itemStack.asMap().entries.map((e) {
                        return Positioned(
                          bottom: e.key * 45.0,
                          child: Container(
                            width: 80,
                            height: 35,
                            decoration: BoxDecoration(
                              color: e.key == itemStack.length - 1
                                  ? Colors.yellow
                                  : Colors.blue.shade200,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: AppColors.primary, width: 2),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              e.value,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                fontFamily: "Fredoka",
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            ),
            // Popped items
            Column(
              children: [
                Text(
                  'Popped',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "Fredoka",
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: 120,
                  height: 200,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.green, width: 3),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: poppedItems.map((item) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 5),
                        width: 80,
                        height: 35,
                        decoration: BoxDecoration(
                          color: Colors.green.shade300,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.green.shade700, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          item,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            fontFamily: "Fredoka",
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        Text(
          'Push Items:',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: availableItems.map((item) {
            return ElevatedButton(
              onPressed: isComplete ? null : () => pushItem(item),
              child: Text(
                item,
                style: TextStyle(fontSize: 18, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(50, 40),
                backgroundColor: Colors.blue,
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isComplete ? null : popItem,
              child: Text(
                'POP',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(100, 40),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: reset,
              child: Text(
                'RESET',
                style: TextStyle(fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(100, 40),
              ),
            ),
          ],
        ),
      ],
    );
  }
}