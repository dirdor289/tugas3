import 'package:flutter/material.dart';

class MoodInputPage extends StatefulWidget {
  const MoodInputPage({super.key});

  @override
  State<MoodInputPage> createState() => _MoodInputPageState();
}

class _MoodInputPageState extends State<MoodInputPage> {
  String selectedMood = "😊";
  double energy = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8CFC1),
        title: const Text("Input Mood"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Pilih Mood Kamu Hari Ini",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ["😊", "🙂", "😐", "😔", "😫"]
                  .map((mood) => GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedMood = mood;
                          });
                        },
                        child: Text(mood,
                            style: TextStyle(
                                fontSize:
                                    selectedMood == mood ? 40 : 30)),
                      ))
                  .toList(),
            ),

            const SizedBox(height: 30),

            const Text("Tingkat Energi"),
            Slider(
              value: energy,
              min: 1,
              max: 5,
              divisions: 4,
              label: energy.toString(),
              onChanged: (value) {
                setState(() {
                  energy = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}