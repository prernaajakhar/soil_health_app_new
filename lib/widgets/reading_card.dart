import 'package:flutter/material.dart';
import '../models/reading.dart';
import 'package:intl/intl.dart';


class ReadingCard extends StatelessWidget {
final Reading reading;
const ReadingCard({super.key, required this.reading});


@override
Widget build(BuildContext context) {
final ts = DateFormat.yMd().add_jm().format(reading.timestamp.toLocal());
return Card(
elevation: 1,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('Latest Reading', style: Theme.of(context).textTheme.titleMedium),
const SizedBox(height: 8),
Text('Temperature: ${reading.temperature.toStringAsFixed(1)} °C', style: Theme.of(context).textTheme.bodyLarge),
Text('Moisture: ${reading.moisture.toStringAsFixed(1)} %', style: Theme.of(context).textTheme.bodyLarge),
const SizedBox(height: 8),
Text('Time: $ts', style: Theme.of(context).textTheme.bodySmall),
],
),
),
);
}
}