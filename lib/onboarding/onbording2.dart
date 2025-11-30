import 'package:code_nova/levels/level_page.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../levels/button.dart';
import 'onbording3.dart';


class Onbording2 extends StatelessWidget {
  const Onbording2({super.key});

  @override
  Widget build(BuildContext context) {
 

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        leading: BackButton(color: AppColors.button,),
        backgroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          GestureDetector(
            onTap: () {
             
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 21),
              child: GestureDetector(
                onTap:() {
                  Navigator.push(context, MaterialPageRoute(builder:(context) => LevelsPage(),));
                },
                child: Text(
                  "Skip",
                  style: TextStyle(
                    fontFamily: "Fredoka",
                    color: AppColors.secondary,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
             Center(child: Image.asset("assets/images/onboarding2.png",width: 300,height: 300,)),
          SizedBox(height: 10,),
               Text("Learn. Play. Code!",
            style: TextStyle(
                fontFamily: "Fredoka",
                  color: AppColors.secondary,
                  fontSize: 36,
                  fontWeight: FontWeight.w400)),
        
            Text('''Solve puzzles, complete space missions,\nand help your robot learn to think like a
                         programmer!''',
              style: TextStyle(
                  fontFamily: "Fredoka",
                  color: AppColors.secondary,
                  fontSize: 18,
                  fontWeight: FontWeight.w400)), 
           
           Spacer(flex: 1,),
            Button(
              nextPage: const Onbording3(),
              label: 'Next',
            ),
           SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}
