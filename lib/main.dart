import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MissionRevealScreen(),
    );
  }
}

class MissionRevealScreen extends StatelessWidget {
  MissionRevealScreen({super.key});
  final List<String> levels = [
    "Small Talk",
    "Confidence",
    "Social Skills",
    "Leadership",
    "Public Speaking"
  ];
  final Map<String, List<String>> tasks = {
    "Small Talk":[
      "Say hello to a Stranger",
      "Smile at 3 people today",
      "Start a 1-minute conversation",
      "Compliment someone sincerely",
      "Ask someone how their day is going",
      "Introduce yourself to someone new",
      "Ask for the time politely",
      "Talk to a cashier confidently",
      "Ask a classmate about their studies",
      "Keep a conversation going for 2 minute",
    ],
    
    "Confidence":[
      "Ask for directions confidently",
      "Order food without hesitation",
      "Maintain eye contact for 10 seconds",
      "Speak clearly in a group conversation",
      "Ask a question in class",
      "Express your opinion respectfully",
      "Walk cofidently through a crowded area",
      "Start a conversation with a classmate",
      "Give someone a genuine compliment",
      "Say thank you confidently and loudly",
    ],
    
    "Social Skills":[
      "Learn and remember someone's name",
      "Ask someone about their hobbies",
      "Join a group discussion for 5 minutes",
      "Tell a short funny story",
      "Listen actively without interrupting",
      "Ask follow-up questions in conversation",
      "Make a new freind today",
      "Encourage someone who looks stressed",
      "Share a positive experience with someone",
      "Talk to someone from a different background",
    ],

    "Leadership":[
      "Hello organize a small group activity",
      "Volunteer to lead a discussion",
      "Motivate a teammate during work",
      "Give constructive feedback politely",
      "Take initiative in a class project",
      "Introduce two people to each other",
      "Resolve a small misunderstanding calmly",
      "Help someone solve a problem",
      "Speak first during a meeting",
      "Encourage quiet people to participate",
    ],

    "Public Speaking":[
      "Speak for 2 minutes about yourself",
      "Present your favorite hobby",
      "Explain your dream career",
      "Describe your daily routine confidently",
      "Speak in front of a mirror for 3 minutes",
      "Record yourself speaking and review it",
      "Tell a story to a small group",
      "Present an idea confidently in class",
      "Give a short motivational speech",
      "Speak for 5 minutes without stopping",
    ],
  };

  void showMission(BuildContext context, String level) {
    List<String> levelTasks = tasks[level] ?? [];

    String task = (levelTasks..shuffle()).first;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("🕵️ Mission Revealed"),
          content: Text("Level: $level\n\n🎯 $task"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Mission Reveal"),
        backgroundColor: Colors.red,
      ),
      body: ListView.builder(
        itemCount: levels.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.grey[900],
            child: ListTile(
              title: Text(
                levels[index],
                style: TextStyle(color: Colors.white),
              ),
              trailing: Icon(Icons.lock, color: Colors.red),
              onTap: () => showMission(context, levels[index]),
            ),
          );
        },
      ),
    );
  }
}