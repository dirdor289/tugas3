import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mood_entry.dart';
import 'monthly_chart_page.dart';
import 'quotes_page.dart';

class HomePage extends StatefulWidget {
  final String userName;

  const HomePage({Key? key, required this.userName}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedMood;
  final TextEditingController moodController = TextEditingController();
  List<MoodEntry> moodList = [];

  @override
  void initState() {
    super.initState();
    loadMood();
  }

  Future<void> loadMood() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('moodData');
    if (data != null) {
      setState(() {
        moodList = MoodEntry.decode(data);
      });
    }
  }

  Future<void> saveMoodToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('moodData', MoodEntry.encode(moodList));
  }

  Color getBackgroundColor() {
    switch (selectedMood) {
      case "Happy":
        return const Color(0xFFFFF3B0);
      case "Calm":
        return const Color(0xFFD9F8E5);
      case "Sad":
        return const Color(0xFFD6E6FF);
      case "Angry":
        return const Color(0xFFFFD6D6);
      default:
        return const Color(0xFFFDEBFF);
    }
  }

  @override
  Widget build(BuildContext context) {
    String today =
        DateFormat('EEEE, dd MMMM yyyy').format(DateTime.now());

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: getBackgroundColor(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Greeting
                Text(
                  "Hi, ${widget.userName} 💗",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  today,
                  style: const TextStyle(fontSize: 14),
                ),

                const SizedBox(height: 30),

                const Text(
                  "How are you feeling today?",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 20),

                // Mood Cards
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    moodCard("Happy", "😄"),
                    moodCard("Calm", "😌"),
                    moodCard("Sad", "😢"),
                    moodCard("Angry", "😡"),
                  ],
                ),

                const SizedBox(height: 35),

                const Text(
                  "Write your mood note ✨",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextField(
                    controller: moodController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Tell me what happened today...",
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (selectedMood != null &&
                          moodController.text.isNotEmpty) {

                        moodList.add(
                          MoodEntry(
                            mood: selectedMood!,
                            note: moodController.text,
                            date: DateTime.now(),
                          ),
                        );

                        await saveMoodToStorage();

                        moodController.clear();
                        selectedMood = null;
                        setState(() {});
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text("Save Mood 💖"),
                  ),
                ),

                const SizedBox(height: 20),

                // Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: moodList.isEmpty
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        MonthlyChartPage(
                                            moodList: moodList),
                                  ),
                                );
                              },
                        child: const Text("Monthly Chart 📊"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const QuotesPage(),
                            ),
                          );
                        },
                        child: const Text("Quotes ✨"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                const Text(
                  "Mood History 📖",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 12),

                ...moodList.reversed.map((mood) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${mood.mood} • ${mood.date.day}/${mood.date.month}/${mood.date.year}",
                          style: const TextStyle(
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 6),
                        Text(mood.note),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget moodCard(String mood, String emoji) {
    bool isSelected = selectedMood == mood;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMood = mood;
        });
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: isSelected ? 1.15 : 1.0,
        child: Container(
          width: 85,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: Column(
            children: [
              Text(
                emoji,
                style: const TextStyle(fontSize: 34),
              ),
              const SizedBox(height: 6),
              Text(
                mood,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}