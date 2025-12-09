// import 'dart:math';
//
// import 'package:flutter/material.dart';
//
//
// class WeighScreen extends StatefulWidget {
//   const WeighScreen({super.key});
//
//   @override
//   State<WeighScreen> createState() => _WeighScreenState();
// }
//
// class _WeighScreenState extends State<WeighScreen> {
//   String _currentWeight = "0.00";
//   String _statusMessage = "Ready to weigh";
//   bool _isLoading = false;
//
//   void _simulateWeighment() {
//     setState(() {
//       _isLoading = true;
//       _statusMessage = "Communicating with scale...";
//     });
//
//     // Simulate network/hardware delay
//     Future.delayed(const Duration(seconds: 3), () {
//       // In a real app, you would fetch the weight from an API call here.
//       // E.g., final actualWeight = await ApiService.getWeight();
//
//       double simulatedWeight = 15000.5 + Random().nextDouble() * 5000;
//
//       setState(() {
//         _currentWeight = simulatedWeight.toStringAsFixed(2);
//         _statusMessage = "Weighment successful! Save to database.";
//         _isLoading = false;
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Weigh My Truck (Simulated)"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text(
//               'Gross Weight',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: Colors.green, width: 3),
//               ),
//               child: Text(
//                 '$_currentWeight kg',
//                 style: const TextStyle(
//                     fontSize: 48,
//                     color: Colors.greenAccent,
//                     fontFamily: 'Monospace'),
//               ),
//             ),
//             const SizedBox(height: 30),
//             _isLoading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//               onPressed: _simulateWeighment,
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                 textStyle: const TextStyle(fontSize: 20),
//               ),
//               child: const Text('Initiate Weighment'),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               _statusMessage,
//               style: TextStyle(
//                 color: _isLoading ? Colors.blue : Colors.grey[700],
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
