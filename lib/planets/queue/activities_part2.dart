import 'package:flutter/material.dart';
import '../../app_colors.dart';

// =========================================================================
// Activity 3: Number Queue Challenge
// =========================================================================
class NumberQueueActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const NumberQueueActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<NumberQueueActivity> createState() => _NumberQueueActivityState();
}

class _NumberQueueActivityState extends State<NumberQueueActivity> {
  List<int> numberQueue = [];
  List<int> targetNumbers = [5, 10, 15];

  void enqueueNumber(int num) {
    setState(() {
      numberQueue.add(num);
      if (numberQueue.length == targetNumbers.length &&
          numberQueue.toString() == targetNumbers.toString()) {
        widget.onComplete();
      }
    });
  }

  void dequeueNumber() {
    setState(() {
      if (numberQueue.isNotEmpty) numberQueue.removeAt(0);
    });
  }

  Widget _numberButton(int num) {
    return ElevatedButton(
      onPressed: () => enqueueNumber(num),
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
          '🎯 Task: Queue numbers in order: 5 → 10 → 15',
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
          child: numberQueue.isEmpty
              ? Center(
            child: Text(
              'Empty',
              style: TextStyle(color: Colors.grey, fontFamily: "Fredoka"),
            ),
          )
              : ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.all(10),
            itemCount: numberQueue.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: 8),
                child: Container(
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.teal.shade300,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    numberQueue[index].toString(),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Fredoka",
                    ),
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
            _numberButton(5),
            SizedBox(width: 10),
            _numberButton(10),
            SizedBox(width: 10),
            _numberButton(15),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: dequeueNumber,
              child: Text('REMOVE', style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

// =========================================================================
// Activity 4: Dequeue in Correct Order Challenge
// =========================================================================
class DequeueOrderActivity extends StatefulWidget {
  final VoidCallback onComplete;
  const DequeueOrderActivity({Key? key, required this.onComplete})
      : super(key: key);

  @override
  State<DequeueOrderActivity> createState() => _DequeueOrderActivityState();
}

class _DequeueOrderActivityState extends State<DequeueOrderActivity> {
  List<String> printQueue = [];
  List<String> dequeuedItems = [];
  List<String> availableDocs = ['Doc A', 'Doc B', 'Doc C', 'Doc D'];
  List<String> targetDequeueOrder = ['Doc A', 'Doc B', 'Doc C'];

  String message = 'Add documents, then dequeue in order: A → B → C';
  bool isComplete = false;

  void addDocument(String doc) {
    setState(() {
      printQueue.add(doc);
      message = '✅ ENQUEUED: $doc';
    });
  }

  void dequeueDocument() {
    if (printQueue.isNotEmpty) {
      final dequeued = printQueue.removeAt(0);
      setState(() {
        dequeuedItems.add(dequeued);
        message = '✅ DEQUEUED: $dequeued';

        // Check if completed correctly
        if (dequeuedItems.length == targetDequeueOrder.length) {
          if (dequeuedItems.toString() == targetDequeueOrder.toString()) {
            isComplete = true;
            message = '🎉 Perfect! You dequeued in correct order!';
            widget.onComplete();
          } else {
            message = '❌ Wrong order! Try again.';
            Future.delayed(Duration(seconds: 2), () {
              setState(() {
                printQueue.clear();
                dequeuedItems.clear();
                message = 'Add documents, then dequeue in order: A → B → C';
              });
            });
          }
        }
      });
    } else {
      setState(() {
        message = '❌ Queue is empty!';
      });
    }
  }

  void reset() {
    setState(() {
      printQueue.clear();
      dequeuedItems.clear();
      isComplete = false;
      message = 'Add documents, then dequeue in order: A → B → C';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎯 Task: Add documents, then DEQUEUE in order: A → B → C',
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
            // Queue visualization
            Column(
              children: [
                Text(
                  'Queue',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "Fredoka",
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: 140,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: AppColors.primary, width: 3),
                  ),
                  child: printQueue.isEmpty
                      ? Center(
                    child: Text(
                      'Empty',
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  )
                      : ListView.builder(
                    padding: EdgeInsets.all(10),
                    itemCount: printQueue.length,
                    itemBuilder: (context, index) {
                      final isFirst = index == 0;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: isFirst
                                ? Colors.yellow.shade300
                                : Colors.blue.shade200,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.primary,
                              width: isFirst ? 3 : 1,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            printQueue[index],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              fontFamily: "Fredoka",
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            // Dequeued items
            Column(
              children: [
                Text(
                  'Dequeued',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: "Fredoka",
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: 140,
                  height: 200,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.green, width: 3),
                  ),
                  child: dequeuedItems.isEmpty
                      ? Center(
                    child: Text(
                      'Empty',
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  )
                      : ListView.builder(
                    itemCount: dequeuedItems.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.green.shade300,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.green.shade700,
                              width: 2,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            dequeuedItems[index],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              fontFamily: "Fredoka",
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        Text(
          'Add Documents:',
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
          alignment: WrapAlignment.center,
          children: availableDocs.map((doc) {
            return ElevatedButton(
              onPressed: isComplete ? null : () => addDocument(doc),
              child: Text(doc, style: TextStyle(fontFamily: "Fredoka")),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade300,
                minimumSize: Size(80, 40),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: isComplete ? null : dequeueDocument,
              child: Text(
                'DEQUEUE',
                style: TextStyle(color: Colors.white, fontFamily: "Fredoka"),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(120, 40),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: reset,
              child: Text('RESET', style: TextStyle(fontFamily: "Fredoka")),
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