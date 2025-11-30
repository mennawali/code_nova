import 'package:code_nova/levels/level_page.dart';
import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../levels/button.dart';
import 'onbording2.dart';



class Onbording1 extends StatelessWidget {
  const Onbording1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        leading: BackButton(color: AppColors.button,),
        backgroundColor: AppColors.primary,
        actions: [
          GestureDetector(
            onTap: () => {},
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder:(context) => LevelsPage(),));
                  },
                  child: Text(
                              "Skip",
                              style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 20,
                    fontFamily: "Fredoka",
                    fontWeight: FontWeight.w400),
                            ),
                ),
              ))
        ],
      ),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          children: [
           Center(child: Image.asset("assets/images/onboarding1.png",width: 300,height: 300,)),
          SizedBox(height: 10,),

            Text("Welcome to CodeNova",textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: "Fredoka",
                  color: AppColors.secondary,
                  fontSize: 32,
                  fontWeight: FontWeight.w400)),
            Text('''Start your space journey where every\n planet teaches you a new coding skill in a\nfun and playful way.''',
            textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: "Fredoka",
                  color: AppColors.secondary,
                  fontSize: 18,
                  fontWeight: FontWeight.w400)), 
            Spacer(flex: 1,),
            Button(nextPage: Onbording2(),label: 'Next',),
            SizedBox(height: 20,),
          ],
        ),
      )
    );
  }
}
   