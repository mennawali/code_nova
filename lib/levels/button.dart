import 'package:flutter/material.dart';

import '../app_colors.dart';


class Button extends StatelessWidget {
  final Widget nextPage;
  final String label;

  const Button({
    super.key,
    required this.nextPage,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, 
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => nextPage),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0x80B0B0B0)
,
          padding: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: "Fredoka",
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: AppColors.secondary,
          ),
        ),
      ),
    );
  }
}
