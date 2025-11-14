import 'package:flutter/material.dart';

import 'level_one_story.dart';

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       home: LevelOneStory(),
     );
  }

}