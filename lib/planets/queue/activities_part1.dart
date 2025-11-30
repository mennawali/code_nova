import 'package:flutter/material.dart';
import '../../app_colors.dart';

// =========================================================================
// Activity 1: Queue Demo - Modified Logic
// =========================================================================
class QueueDemoActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const QueueDemoActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<QueueDemoActivity> createState() => _QueueDemoActivityState();
}

class _QueueDemoActivityState extends State<QueueDemoActivity> {
  List<String> customerQueue = [];
  static const int maxSize = 6;
  String message = 'Ready! Add 3 customers to the queue.';
  bool hasAddedThree = false;
  bool hasDequeuedToOne = false;
  bool hasPeekedLast = false;

  void enqueueCustomer() {
    if (customerQueue.length < maxSize) {
      final newCustomer = 'Customer ${customerQueue.length + 1}';
      setState(() {
        customerQueue.add(newCustomer);
        message = '✅ ENQUEUED: $newCustomer (Joined the line)';

        // Check if 3 customers have been added
        if (customerQueue.length == 3 && !hasAddedThree) {
          hasAddedThree = true;
          message = '✅ Great! Now DEQUEUE until only 1 customer remains.';
        } else if (customerQueue.length > 3 && !hasDequeuedToOne) {
          message = '⚠️ You added too many! Dequeue to get back to 1 customer.';
        }

        _checkCompletion();
      });
    } else {
      setState(() {
        message = '❌ QUEUE FULL! Max capacity reached ($maxSize).';
      });
    }
  }

  void dequeueCustomer() {
    if (customerQueue.isNotEmpty) {
      final served = customerQueue.first;
      setState(() {
        customerQueue.removeAt(0);
        message = '✅ DEQUEUED: $served (First in, First served!)';

        // Check if dequeued to exactly 1 customer after adding 3
        if (hasAddedThree && customerQueue.length == 1 && !hasDequeuedToOne) {
          hasDequeuedToOne = true;
          message = '✅ Perfect! Now PEEK at the last customer.';
        } else if (customerQueue.isEmpty) {
          message = '❌ Queue is empty now. Start over by adding customers.';
          hasAddedThree = false;
          hasDequeuedToOne = false;
        }

        _checkCompletion();
      });
    } else {
      setState(() {
        message = '❌ QUEUE EMPTY! No customers waiting.';
      });
    }
  }

  void peekFront() {
    if (customerQueue.isNotEmpty) {
      setState(() {
        message = '👀 PEEK: ${customerQueue[0]} is at the front!';

        // Check if this completes the task
        if (hasAddedThree && hasDequeuedToOne && customerQueue.length == 1) {
          hasPeekedLast = true;
          message = '🎉 COMPLETE! You peeked at the last customer: ${customerQueue[0]}';
          _checkCompletion();
        }
      });
    } else {
      setState(() {
        message = '👀 Queue is empty. No one to peek at.';
      });
    }
  }

  void _checkCompletion() {
    if (hasAddedThree && hasDequeuedToOne && hasPeekedLast) {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Add 3 customers → Dequeue to 1 → PEEK the last one!',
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
              fontSize: 16,
              fontFamily: "Fredoka",
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20),
        Container(
          width: 300,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary, width: 3),
          ),
          child: customerQueue.isEmpty
              ? Center(
            child: Text(
              'Queue is empty',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 16,
                fontFamily: "Fredoka",
              ),
            ),
          )
              : ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.all(10),
            itemCount: customerQueue.length,
            itemBuilder: (context, index) {
              final isFirst = index == 0;
              final isLast = index == customerQueue.length - 1;
              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: Container(
                  width: 80,
                  decoration: BoxDecoration(
                    color: isFirst
                        ? Colors.green.shade300
                        : isLast && customerQueue.length == 1
                        ? Colors.amber.shade300
                        : Colors.blue.shade200,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.primary,
                      width: isFirst ? 3 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    customerQueue[index],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      fontFamily: "Fredoka",
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: enqueueCustomer,
              child: Text(
                'ENQUEUE',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: dequeueCustomer,
              child: Text('DEQUEUE', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: peekFront,
              child: Text(
                'PEEK',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            ),
          ],
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 2: Color Queue Challenge
// =========================================================================
class ColorQueueActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const ColorQueueActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<ColorQueueActivity> createState() => _ColorQueueActivityState();
}

class _ColorQueueActivityState extends State<ColorQueueActivity> {
  List<Color> colorQueue = [];
  List<Color> targetColors = [Colors.purple, Colors.orange, Colors.pink];

  void enqueueColor(Color color) {
    setState(() {
      colorQueue.add(color);
      if (colorQueue.length == targetColors.length &&
          colorQueue.toString() == targetColors.toString()) {
        widget.onComplete();
      }
    });
  }

  void dequeueColor() {
    setState(() {
      if (colorQueue.isNotEmpty) colorQueue.removeAt(0);
    });
  }

  Widget _colorButton(Color color) {
    return ElevatedButton(
      onPressed: () => enqueueColor(color),
      child: Text(''),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(50, 40),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Queue colors in order: Purple → Orange → Pink',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontFamily: "Fredoka",
          ),
        ),
        SizedBox(height: 20),
        Container(
          width: 300,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primary, width: 3),
          ),
          child: colorQueue.isEmpty
              ? Center(
            child: Text(
              'Empty',
              style: TextStyle(color: Colors.grey, fontFamily: "Fredoka"),
            ),
          )
              : ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.all(10),
            itemCount: colorQueue.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: Container(
                  width: 60,
                  decoration: BoxDecoration(
                    color: colorQueue[index],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _colorButton(Colors.purple),
            SizedBox(width: 10),
            _colorButton(Colors.orange),
            SizedBox(width: 10),
            _colorButton(Colors.pink),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: dequeueColor,
              child: Text('REMOVE', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}