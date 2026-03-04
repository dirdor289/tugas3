import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'mood_entry.dart';

class MonthlyChartPage extends StatelessWidget {
  final List<MoodEntry> moodList;

  const MonthlyChartPage({Key? key, required this.moodList})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    var thisMonth = moodList.where((mood) =>
        mood.date.month == now.month &&
        mood.date.year == now.year);

    int happy = 0;
    int calm = 0;
    int sad = 0;
    int angry = 0;

    for (var mood in thisMonth) {
      switch (mood.mood) {
        case "Happy":
          happy++;
          break;
        case "Calm":
          calm++;
          break;
        case "Sad":
          sad++;
          break;
        case "Angry":
          angry++;
          break;
      }
    }

    Map<String, int> moodCount = {
      "Happy": happy,
      "Calm": calm,
      "Sad": sad,
      "Angry": angry,
    };

    String insight = "No mood data yet 🌸";

    if (moodCount.values.any((e) => e > 0)) {
      String topMood =
          moodCount.entries.reduce((a, b) => a.value > b.value ? a : b).key;

      switch (topMood) {
        case "Happy":
          insight = "You were happiest this month 💛";
          break;
        case "Calm":
          insight = "You felt peaceful most days 🌿";
          break;
        case "Sad":
          insight = "It was a tough month 💙";
          break;
        case "Angry":
          insight = "Lots of intense emotions ❤️";
          break;
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Monthly Mood Chart 📊")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              insight,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: BarChart(
                BarChartData(
                  maxY: 10,
                  barGroups: [
                    makeBar(0, happy.toDouble(), Colors.amber),
                    makeBar(1, calm.toDouble(), Colors.green),
                    makeBar(2, sad.toDouble(), Colors.blue),
                    makeBar(3, angry.toDouble(), Colors.red),
                  ],
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text("😄");
                            case 1:
                              return const Text("😌");
                            case 2:
                              return const Text("😢");
                            case 3:
                              return const Text("😡");
                          }
                          return const Text("");
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData makeBar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 25,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }
}