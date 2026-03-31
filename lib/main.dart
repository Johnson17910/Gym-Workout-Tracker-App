import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> workouts = [];
  TextEditingController c = TextEditingController();

  void addWorkout() {
    if (c.text.isEmpty) return;
    setState(() {
      workouts.add(c.text);
      c.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gym Tracker")),
      body: Column(
        children: [
          TextField(
            controller: c,
            decoration: InputDecoration(
              hintText: "Enter workout",
              suffixIcon: IconButton(
                icon: const Icon(Icons.add),
                onPressed: addWorkout,
              ),
            ),
            onSubmitted: (_) => addWorkout(),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: workouts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(workouts[index]),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SecondPage(name: workouts[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String name;

  const SecondPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workout Page")),
      body: Center(
        child: Text(name),
      ),
    );
  }
}