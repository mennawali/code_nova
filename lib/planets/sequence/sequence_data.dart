

class SequenceItem {
  final String id;
  final String text;

  const SequenceItem({
    required this.id,
    required this.text,
  });
}

class SequenceChallenge {
  final int id;
  final List<SequenceItem> correctSequence;
  final List<SequenceItem> items;

  const SequenceChallenge({
    required this.id,
    required this.correctSequence,
    required this.items,
  });
}

class SequenceData {
  static const List<SequenceChallenge> challenges = [
    // Challenge 1: Rocket Launch
    SequenceChallenge(
      id: 1,
      correctSequence: [
        SequenceItem(id: 'fuel', text: 'Add fuel'),
        SequenceItem(id: 'check', text: '''   Check 
   systems'''),
        SequenceItem(id: 'countdown', text: ''' Countdown
     3...2...1'''),
        SequenceItem(id: 'launch', text: ''' Launch the 
     rocket'''),
      ],
      items: [
        SequenceItem(id: 'countdown', text: ''' Countdown
     3...2...1'''),
        SequenceItem(id: 'fuel', text: 'Add fuel'),
        SequenceItem(id: 'launch', text: ''' Launch the 
     rocket'''),
        SequenceItem(id: 'check', text: '''   Check 
   systems'''),
      ],
    ),
    // Challenge 2: Plant Growth
    SequenceChallenge(
      id: 2,
      correctSequence: [
        SequenceItem(id: 'soil', text: '''   Put soil in   
      the pot'''),
        SequenceItem(id: 'seed', text: '''    Plant the         
        seed'''),
        SequenceItem(id: 'water', text: ''' Add water'''),
        SequenceItem(id: 'grows', text: '''   The flower 
       grows'''),
      ],
      items: [
        SequenceItem(id: 'water', text: ''' Add water'''),
        SequenceItem(id: 'seed', text: '''    Plant the         
        seed'''),
        SequenceItem(id: 'grows', text: '''   The flower 
       grows'''),
        SequenceItem(id: 'soil', text: '''   Put soil in   
      the pot'''),
      ],
    ),
    // Challenge 3: Cooking Egg
    SequenceChallenge(
      id: 3,
      correctSequence: [
        SequenceItem(id: 'crack', text: ''' Crack the  
       egg'''),
        SequenceItem(id: 'pour', text: '''  Pour it into   
     the pan'''),
        SequenceItem(id: 'cook', text: '''  Cook for a 
few seconds'''),
        SequenceItem(id: 'serve', text: '''   Serve it   
  on a plate'''),
      ],
      items: [
        SequenceItem(id: 'crack', text: ''' Crack the  
       egg'''),
        SequenceItem(id: 'cook', text: '''  Cook for a 
few seconds'''),
        SequenceItem(id: 'pour', text: '''  Pour it into   
     the pan'''),
        SequenceItem(id: 'serve', text: '''   Serve it   
  on a plate'''),
      ],
    ),
  ];
}