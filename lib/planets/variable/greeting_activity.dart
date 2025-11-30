// lib/variable_planet/activities/greeting_activity.dart

import 'package:flutter/material.dart';
import 'package:code_nova/app_colors.dart';

class GreetingActivity extends StatefulWidget {
  final Function(bool) onComplete;

  const GreetingActivity({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<GreetingActivity> createState() => _GreetingActivityState();
}

class _GreetingActivityState extends State<GreetingActivity> {
  final TextEditingController _nameController = TextEditingController();
  String greeting = '';

  void sayHello() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        greeting = 'Hello, ${_nameController.text}!';
      });
      widget.onComplete(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.story,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.secondary, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'name = ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      fontFamily: 'Fredoka',
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Type here',
                        filled: true,
                        fillColor: AppColors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                      style: TextStyle(fontFamily: "Fredoka"),
                      onSubmitted: (_) => sayHello(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: sayHello,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: Text(
            'Say Hello! 👋',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              fontFamily: "Fredoka",
            ),
          ),
        ),
        if (greeting.isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.story,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.secondary, width: 2),
            ),
            child: Row(
              children: [
                const Text('🤖', style: TextStyle(fontSize: 40)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'greeting = "$greeting"',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                          fontFamily: 'Fredoka',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        greeting,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                          fontFamily: "Fredoka",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}