import 'dart:math';
import '../models/reading.dart';


/// Mock Bluetooth service. Swap with real BLE later.
class BluetoothService {
final _rng = Random();


Future<bool> scanAndConnect() async {
await Future.delayed(const Duration(milliseconds: 600));
return true; // pretend we found and connected to a device
}


Future<Reading> fetchReading() async {
await Future.delayed(const Duration(milliseconds: 500));
final now = DateTime.now().toUtc();
final temp = 18 + _rng.nextDouble() * 14; // 18–32 °C
final moist = 30 + _rng.nextDouble() * 50; // 30–80 %
return Reading(timestamp: now, temperature: double.parse(temp.toStringAsFixed(1)), moisture: double.parse(moist.toStringAsFixed(1)));
}
}