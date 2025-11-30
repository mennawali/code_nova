import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../levels/button.dart';
import '../levels/level_page.dart';



class Onbording3 extends StatelessWidget {
  const Onbording3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        leading: BackButton(color: AppColors.button,),
        backgroundColor: AppColors.primary,
        
      ),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          children: [
             Center(child: Image.asset("assets/images/onbording3.png",width: 300,height: 300,)),
          SizedBox(height: 10,),
               Text("Your Coding \nGalaxy Awaits!",
               textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: "Fredoka",
                  color: AppColors.primary,
                  fontSize: 36,
                  fontWeight: FontWeight.w400)),
        
            Text( "Travel through the stars, unlock new\n planets, and become a real space coder!",
            textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: "Fredoka",
                  color: AppColors.secondary,
                  fontSize: 20,
                  fontWeight: FontWeight.w400)), 
           

           Spacer(flex: 1,),
            Button(nextPage: LevelsPage(),label: 'Start',),
            SizedBox(height: 20,)
          ],
        ),
      )
    );
  }
}