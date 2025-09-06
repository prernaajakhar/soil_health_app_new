import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/reading.dart';


class MoistureChart extends StatelessWidget {
final List<Reading> readings; // assumes newest first
const MoistureChart({super.key, required this.readings});


@override
Widget build(BuildContext context) {
final points = readings.asMap().entries.map((e) {
final x = readings.length - 1 - e.key; // left = older
return FlSpot(x.toDouble(), e.value.moisture);
}).toList()
..sort((a, b) => a.x.compareTo(b.x));


return LineChart(
LineChartData(
minY: 0,
lineBarsData: [
LineChartBarData(
spots: points,
isCurved: true,
dotData: const FlDotData(show: false),
),
],
titlesData: const FlTitlesData(show: false),
gridData: const FlGridData(show: false),
borderData: FlBorderData(show: false),
),
);
}
}