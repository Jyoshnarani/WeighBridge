// import 'dart:async';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:flutter_libserialport/flutter_libserialport.dart';
//
//
//
// class WeighbridgeApp extends StatelessWidget {
//   const WeighbridgeApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Weighbridge Calculator',
//       home: WeighbridgeScreen(),
//     );
//   }
// }
//
// class WeighbridgeScreen extends StatefulWidget {
//   const WeighbridgeScreen({super.key});
//
//   @override
//   WeighbridgeScreenState createState() => WeighbridgeScreenState();
// }
//
// class WeighbridgeScreenState extends State<WeighbridgeScreen> {
//   List<String> _availablePorts = [];
//   String _selectedPort = 'None';
//   String _liveWeight = '0.00 kg';
//   String _weight1 = 'N/A';
//   String _weight2 = 'N/A';
//   String _difference = 'N/A';
//
//   SerialPort? _port;
//   SerialPortReader? _reader;
//   final TextEditingController _liveWeightController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _getAvailablePorts();
//     _liveWeightController.text = _liveWeight;
//   }
//
//   Future<void> _getAvailablePorts() async {
//     List<String> ports = SerialPort.availablePorts;
//     setState(() {
//       _availablePorts = ports;
//       if (ports.isNotEmpty) {
//         _selectedPort = ports.first;
//       }
//     });
//   }
//
//   void _connectToPort() {
//     _disconnectFromPort(); // Close any existing port first
//
//     try {
//       _port = SerialPort(_selectedPort);
//       if (!_port!.openReadWrite()) {
//         _showError("Failed to open port: ${_port!.name}");
//         return;
//       }
//
//       // Configure port parameters (adjust these to match your scale's manual)
//       SerialPortConfig config = _port!.config;
//       config.baudRate = 9600;
//       config.bits = 8;
//       config.stopBits = 1;
//       config.parity = SerialPortParity.none;
//       _port!.config = config;
//
//       _startListening();
//       _showError("Port $_selectedPort connected and configured.");
//     } catch (e) {
//       _showError("Error connecting to port: $e");
//     }
//   }
//
//   void _startListening() {
//     _reader = SerialPortReader(_port!, timeout: 1000);
//     _reader!.stream.listen((Uint8List data) {
//       // Decode data (most scales send ASCII strings with line endings)
//       String rawData = String.fromCharCodes(data).trim();
//       // Simple parsing: find a number in the string (example)
//       RegExp weightRegExp = RegExp(r"(\d+\.\d+)\s*kg"); // Adjust regex for your scale's output format
//
//       var match = weightRegExp.firstMatch(rawData);
//       if (match != null) {
//         String weightValue = match.group(1)!;
//         setState(() {
//           _liveWeight = '$weightValue kg';
//           _liveWeightController.text = _liveWeight;
//         });
//       } else if (double.tryParse(rawData) != null) {
//         // If it's just a raw number, use that
//         setState(() {
//           _liveWeight = '$rawData kg';
//           _liveWeightController.text = _liveWeight;
//         });
//       }
//     });
//   }
//
//   void _disconnectFromPort() {
//     _reader?.close();
//     _port?.close();
//     _port?.dispose();
//   }
//
//   void _storeWeight1() {
//     setState(() {
//       _weight1 = _liveWeight;
//       _calculateDifference();
//     });
//   }
//
//   void _storeWeight2() {
//     setState(() {
//       _weight2 = _liveWeight;
//       _calculateDifference();
//     });
//   }
//
//   void _calculateDifference() {
//     // Need valid numbers to calculate difference
//     if (_weight1 != 'N/A' && _weight2 != 'N/A') {
//       double w1 = double.parse(_weight1.replaceAll(' kg', ''));
//       double w2 = double.parse(_weight2.replaceAll(' kg', ''));
//       double diff = (w2 - w1).abs(); // Use absolute difference for net weight
//
//       setState(() {
//         _difference = "${diff.toStringAsFixed(2)} kg";
//       });
//     }
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
//   }
//
//   @override
//   void dispose() {
//     _disconnectFromPort();
//     _liveWeightController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Weighbridge Calculator")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // --- Port Selection ---
//             Expanded(child: child, flex: ,)
//             Row(
//               children: [
//                 // DropdownButton<String>(
//                 //   value: _selectedPort,
//                 //   items: _availablePorts.map((String port) {
//                 //     return DropdownMenuItem<String>(value: port, child: Text(port));
//                 //   }).toList(),
//                 //   onChanged: (newValue) {
//                 //     setState(() {_selectedPort = newValue!;});
//                 //   },
//                 // ),
//                 // const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: _connectToPort,
//                   child: const Text("Connect Serial Port"),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//
//             // --- Live Weight Display ---
//             TextField(
//               controller: _liveWeightController,
//               readOnly: true,
//               style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//               decoration: const InputDecoration(
//                   labelText: "Live Weight",
//                   border: OutlineInputBorder(),
//                   suffixText: 'kg'
//               ),
//             ),
//             const SizedBox(height: 30),
//
//             // --- Weight Storage and Calculation ---
//             ElevatedButton(
//               onPressed: _liveWeight != '0.00 kg' ? _storeWeight1 : null,
//               child: const Text("Capture Weight 1 (Tare/Gross)"),
//             ),
//             const SizedBox(height: 10),
//             Text("Stored Weight 1: $_weight1", style: const TextStyle(fontSize: 18)),
//
//             const SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: _liveWeight != '0.00 kg' ? _storeWeight2 : null,
//               child: const Text("Capture Weight 2 (Gross/Tare)"),
//             ),
//             const SizedBox(height: 10),
//             Text("Stored Weight 2: $_weight2", style: const TextStyle(fontSize: 18)),
//
//             const SizedBox(height: 40),
//
//             // --- Difference Display ---
//             Card(
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   children: [
//                     const Text("Net Weight Difference:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 10),
//                     Text(
//                       _difference,
//                       style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.blueAccent),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
