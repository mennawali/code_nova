import 'package:code_nova/planets/queue/queue_planet.dart';
import 'package:code_nova/planets/sequence/sequence_planet_screen.dart';
import 'package:code_nova/planets/stack/stack_planet.dart';
import 'package:code_nova/planets/variable/variable_planet_screen.dart';
import 'package:flutter/material.dart';






import 'condition/condition_planet_screen.dart';
import 'function/function_planet.dart';
import 'loop/loop_planet.dart';



class PlanetScreens {

  static Widget getPlanetScreen(int levelIndex) {
    return [
      SequencePlanet(levelIndex: 0),   // Level 0
      VariablePlanet(levelIndex: 1),   // Level 1
      ConditionPlanet(levelIndex: 2),  // Level 2
      LoopPlanet(levelIndex: 3),       // Level 3
      FunctionPlanet(levelIndex: 4),   // Level 4
      StackPlanet(levelIndex: 5),      // Level 5
      QueuePlanet(levelIndex: 6),      // Level 6
    ][levelIndex];
  }
}