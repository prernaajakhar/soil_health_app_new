class Reading {
final DateTime timestamp;
final double temperature;
final double moisture;


Reading({required this.timestamp, required this.temperature, required this.moisture});


Map<String, dynamic> toMap() => {
'timestamp': timestamp.toUtc(),
'temperature': temperature,
'moisture': moisture,
};


factory Reading.fromMap(Map<String, dynamic> map) {
final ts = map['timestamp'];
return Reading(
timestamp: ts is DateTime ? ts : DateTime.tryParse(ts?.toString() ?? '')?.toUtc() ?? DateTime.now().toUtc(),
temperature: (map['temperature'] as num).toDouble(),
moisture: (map['moisture'] as num).toDouble(),
);
}
}