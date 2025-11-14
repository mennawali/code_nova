import 'package:code_nova/app_colors.dart';
import 'package:code_nova/sequence_planet.dart';
import 'package:flutter/material.dart';

class LevelOneStory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body:
      SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 31),
              child: Text(
                "Story Time",
                style: TextStyle(
                  color: AppColors.secondary,
                  fontFamily: "Fredoka",
                  fontSize: 40,
                ),
              ),
            ),
            Center(
              child: Image(
                image: AssetImage("assets/images/planet1.png"),
                width: 310,
                height: 320,
              ),
            ),
            Text(
              '''
            You reached a planet where 
            robots forgot how to do things in 
            order!  
            They launch rockets before the 
            countdown and make sandwiches 
            before the bread . 
            Fix the planet by learning to 
            follow steps in the right 
            sequence!
            ''',
              style: TextStyle(
                color:AppColors.story,
                fontSize: 25,
                fontFamily:"Fredoka",
        
        
        
        
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: Container(
                  width:350,
                  height:60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color:AppColors.button,
                  ),
                  child: ElevatedButton(style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.button,

                    elevation: 0
                  ),
                      onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SequencePlanet(),));

                  }, child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Let's Go",
                      style: TextStyle(
                        color:AppColors.secondary,
                        fontSize: 27,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  )),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
