import 'story_model.dart';

List<Story> stories = [
  Story(
    title: "Sequence Planet",
    videoPath: 'assets/videos/sequence.mp4',
    text: '''
🚀 You land on a new planet called SequencePlanet!

Here, every robot must follow steps in the exact order — Step 1 → Step 2 → Step 3 → Step 4

If a robot changes the order… everything turns silly!

One robot tried to:
Brush teeth 🪥 THEN eat breakfast 🥞

And guess what? He got a toothache because he didn't follow the right sequence! 😖🦷

The robots are confused. They don't understand that some things must happen in the right sequence.

Your mission: Help the robots follow steps in order so their day doesn't get messy!
''',
  ),

  Story(
    title: "Variable Planet",
    videoPath: 'assets/videos/variables.mp4',
    text: '''
Robo runs into the jungle and finds three glowing boxes that change colors.

Each box shows a name above it — “name”, “energy”, and “speed” — like magic labels.

When Robo touches them, the boxes fill with light: “Robo” in name, 50 in energy, and 3 in speed.

A monster appears, so Robo changes the speed box from 3 to 10 and escapes shouting, “The magic boxes can change!
''',
  ),

  Story(
    title: "Condition Planet",
    videoPath: 'assets/videos/condition.mp4',
    text: '''
Robo walks to the playground. He sees the traffic light.
Robo thinks:

If the light is green, I can walk.

Else, I must wait.

The light is red. Robo waits. The cars pass safely.
(Lesson: “if/else” helps Robo stay safe.)

At the playground, Robo sees a slide and a swing.
Robo thinks:

If it’s sunny, I will use the slide.

Else, I play on the swing under the tree.

It’s sunny! Robo climbs the slide and has fun.
(Lesson: Robo makes decisions based on the situation.)


It’s time to go home. Robo’s mom asks:

If you cleaned your toys, you can have a cookie.

Else, no cookie today.

Robo cleaned everything. Mom gives him a cookie. Robo smiles!
''',
  ),

  Story(
    title: "Loop Planet",
    videoPath: 'assets/videos/loops.mp4',
    text: '''
Robo walks in the garden and sees 5 thirsty flowers.
He thinks:
“Oh no! I need to pour water on each flower… 1, 2, 3, 4, 5. That’s a lot!”

 
Robo says to himself:
“Instead of writing the same instruction 5 times, I can just repeat the action 5 times!”

He writes in his robot notebook:

water_flower()
repeat 5 times


 
Robo waters flower 1

Robo waters flower 2

Robo waters flower 3

Robo waters flower 4

Robo waters flower 5

Robo doesn’t have to remember each step—the loop does it for him!

 
All 5 flowers are watered and smiling. Robo jumps with joy:
“Loops are amazing! I can repeat actions many times without getting confused or tired!”
''',
  ),

  Story(
    title: "Function Planet",
    videoPath: 'assets/videos/function.mp4',
    text: '''
In a shiny robot town, little Robo woke up every morning feeling tired.
Every day he had to do the same boring tasks:

open his door

turn on his light

brush his metal teeth

clean his room

Robo sighed,
“I repeat these things every single day!”

One afternoon, his friend MiniBot visited and saw Robo complaining.

MiniBot said,
“Robo, why don’t you create a function?
A function lets you put many actions in one place and run them with one command!”

Robo’s eyes lit up.
“Really? One command only?!”

So Robo sat at his tiny robot desk and created a magic button called:

morningRoutine()

Inside it he added all his steps:

openDoor()

turnOnLight()

brushTeeth()

cleanRoom()

The next morning, Robo pressed the button.

WHOOOSH! BEEP! SWEEP!
Everything happened super fast!

Robo cheered,
“Wow! A function is like a shortcut for life!”

From that day on, whenever Robo wanted to do many things at once,
he just pressed one magic button.

And he finally had more time to play with MiniBot. 
''',
  ),

  Story(
    title: "Stack Planet",
    videoPath: 'assets/videos/stack.mp4',
    text: '''
In RoboLand, little Robo worked in a robot café.
His job was to stack clean plates on a tall metal table.

Robo always put the newest plate on top of the tower.
He called it the Plate Stack.

One day, a robot customer said,
“Robo, I want a plate!”

Robo reached for the bottom plate.

CRASH!
All the plates fell!

Chef Mega shouted,
“No, Robo! Stacks don’t work like that!”

Robo blinked.
“Then how do they work?”

Chef Mega explained:

⭐ “In a stack, the last plate you put is the first plate you take.

It’s called LIFO – Last In, First Out.”

To practice, Robo tried again.

He stacked plates like this:
1st → 2nd → 3rd → 4th (on top)

Now a customer asked for a plate.

Robo grabbed the top plate, the last one he added…

Perfect! No plates fell.

Robo cheered:
“So a stack is like a tower where you take from the top first!”

From that day, Robo became the best plate stacker in all of RoboLand. 
''',
  ),

  Story(
    title: "Queue Planet",
    videoPath: 'assets/videos/queue.mp4',
    text: '''
Robo owned a candy shop in RoboLand. Every day, little robots came to get candy.

Robo noticed a problem: sometimes the robots pushed and bumped into each other, and some got candy before others.

Robo thought, “I need a fair way to give candy to everyone.”

He told the robots:
“Form a line. The robot who comes first gets candy first, the next one gets candy next, and so on.”

The robots followed Robo’s rule. Now, each robot waited patiently in the line. Robo started handing out candy from the front of the line.

“This is called a queue in programming,” Robo explained.
“First In, First Out—the first robot in line gets candy first!”

Thanks to Robo’s queue, every robot got candy without pushing or waiting too long. Everyone was happy, and Robo smiled.
''',
  ),

];
