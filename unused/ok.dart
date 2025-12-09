// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart'; // Required for date formatting
// import 'dart:async'; // Required for Timer or Future.delayed
// import 'dart:math'; // Required for Random for simulated weight
// import 'package:collection/collection.dart'; // Required for firstWhereOrNull
//
// void main() {
//   runApp(const MyApp());
// }
//
// /// Data model for geographical coordinates and last update time.
// class Location {
//   final double latitude;
//   final double longitude;
//   final DateTime lastUpdated;
//
//   Location({
//     required this.latitude,
//     required this.longitude,
//     required this.lastUpdated,
//   });
//
//   factory Location.fromJson(Map<String, dynamic> json) {
//     return Location(
//       latitude: (json['latitude'] as num).toDouble(),
//       longitude: (json['longitude'] as num).toDouble(),
//       lastUpdated: DateTime.parse(json['lastUpdated'] as String),
//     );
//   }
// }
//
// /// Data model for a truck driver.
// class Driver {
//   final String id;
//   final String name;
//   final String licenseNumber;
//
//   Driver({required this.id, required this.name, required this.licenseNumber});
//
//   factory Driver.fromJson(Map<String, dynamic> json) {
//     return Driver(
//       id: json['id'] as String,
//       name: json['name'] as String,
//       licenseNumber: json['licenseNumber'] as String,
//     );
//   }
// }
//
// /// Data model for shipment details associated with a truck.
// class ShipmentDetails {
//   final String shipmentId;
//   final int cargoWeightLbs;
//   final bool hazardousMaterials;
//   final String origin;
//   final String destination;
//   final double? grossWeightKg;
//   final DateTime? inDateTime;
//   final double? grossOutWeightKg; // New field for "Out" gross weight
//   final DateTime? outDateTime; // New field for "Out" date and time
//
//   ShipmentDetails({
//     required this.shipmentId,
//     required this.cargoWeightLbs,
//     required this.hazardousMaterials,
//     required this.origin,
//     required this.destination,
//     this.grossWeightKg,
//     this.inDateTime,
//     this.grossOutWeightKg, // Initialize new field
//     this.outDateTime, // Initialize new field
//   });
//
//   // Method to create a new ShipmentDetails instance with updated values
//   ShipmentDetails copyWith({
//     String? shipmentId,
//     int? cargoWeightLbs,
//     bool? hazardousMaterials,
//     String? origin,
//     String? destination,
//     double? grossWeightKg,
//     DateTime? inDateTime,
//     double? grossOutWeightKg, // Add to copyWith
//     DateTime? outDateTime, // Add to copyWith
//   }) {
//     return ShipmentDetails(
//       shipmentId: shipmentId ?? this.shipmentId,
//       cargoWeightLbs: cargoWeightLbs ?? this.cargoWeightLbs,
//       hazardousMaterials: hazardousMaterials ?? this.hazardousMaterials,
//       origin: origin ?? this.origin,
//       destination: destination ?? this.destination,
//       grossWeightKg: grossWeightKg ?? this.grossWeightKg,
//       inDateTime: inDateTime ?? this.inDateTime,
//       grossOutWeightKg: grossOutWeightKg ?? this.grossOutWeightKg,
//       outDateTime: outDateTime ?? this.outDateTime,
//     );
//   }
//
//   factory ShipmentDetails.fromJson(Map<String, dynamic> json) {
//     return ShipmentDetails(
//       shipmentId: json['shipmentId'] as String,
//       cargoWeightLbs: (json['cargoWeightLbs'] as num).toInt(),
//       hazardousMaterials: json['hazardousMaterials'] as bool,
//       origin: json['origin'] as String,
//       destination: json['destination'] as String,
//       grossWeightKg: (json['grossWeightKg'] as num?)?.toDouble(),
//       inDateTime: json['inDateTime'] != null
//           ? DateTime.parse(json['inDateTime'] as String)
//           : null,
//       grossOutWeightKg: (json['grossOutWeightKg'] as num?)
//           ?.toDouble(), // Handle new field
//       outDateTime: json['outDateTime'] != null
//           ? DateTime.parse(json['outDateTime'] as String)
//           : null, // Handle new field
//     );
//   }
// }
//
// /// Data model for a single truck.
// class Truck {
//   final String id;
//   final String licensePlate;
//   final String make;
//   final String model;
//   final int year;
//   final String status;
//   final Location location;
//   final Driver? driver;
//   final ShipmentDetails? shipmentDetails;
//
//   Truck({
//     required this.id,
//     required this.licensePlate,
//     required this.make,
//     required this.model,
//     required this.year,
//     required this.status,
//     required this.location,
//     this.driver,
//     this.shipmentDetails,
//   });
//
//   // Method to create a new Truck instance with updated values
//   Truck copyWith({
//     String? id,
//     String? licensePlate,
//     String? make,
//     String? model,
//     int? year,
//     String? status,
//     Location? location,
//     Driver? driver,
//     ShipmentDetails? shipmentDetails,
//   }) {
//     return Truck(
//       id: id ?? this.id,
//       licensePlate: licensePlate ?? this.licensePlate,
//       make: make ?? this.make,
//       model: model ?? this.model,
//       year: year ?? this.year,
//       status: status ?? this.status,
//       location: location ?? this.location,
//       driver: driver ?? this.driver,
//       shipmentDetails: shipmentDetails ?? this.shipmentDetails,
//     );
//   }
//
//   factory Truck.fromJson(Map<String, dynamic> json) {
//     return Truck(
//       id: json['id'] as String,
//       licensePlate: json['licensePlate'] as String,
//       make: json['make'] as String,
//       model: json['model'] as String,
//       year: (json['year'] as num).toInt(),
//       status: json['status'] as String,
//       location: Location.fromJson(json['location'] as Map<String, dynamic>),
//       driver: json['driver'] != null
//           ? Driver.fromJson(json['driver'] as Map<String, dynamic>)
//           : null,
//       shipmentDetails: json['shipmentDetails'] != null
//           ? ShipmentDetails.fromJson(
//         json['shipmentDetails'] as Map<String, dynamic>,
//       )
//           : null,
//     );
//   }
// }
//
// /// A [ChangeNotifier] that manages a list of [Truck] objects.
// ///
// /// This class provides the truck data to the UI and can be extended
// /// to include methods for modifying the list (e.g., adding, removing trucks).
// class TruckDataProvider extends ChangeNotifier {
//   final List<Truck> _trucks = <Truck>[];
//
//   TruckDataProvider() {
//     _loadTruckData();
//   }
//
//   void _loadTruckData() {
//     final List<Map<String, dynamic>> jsonData = <Map<String, dynamic>>[
//       <String, dynamic>{
//         "id": "TRK12345",
//         "licensePlate": "AB123CD",
//         "make": "Volvo",
//         "model": "VNL 760",
//         "year": 2022,
//         "status": "Arrived",
//         "location": <String, dynamic>{
//           "latitude": 40.7128,
//           "longitude": -74.0060,
//           "lastUpdated": "2025-11-20T13:45:00Z",
//         },
//         "driver": <String, dynamic>{
//           "id": "DRV9876",
//           "name": "John Doe",
//           "licenseNumber": "D1234567",
//         },
//         "shipmentDetails": <String, dynamic>{
//           "shipmentId": "SHP67890",
//           "cargoWeightLbs": 35000,
//           "hazardousMaterials": false,
//           "origin": "Mumbai",
//           "destination": "delhi",
//           // No inDateTime for initial load, will be null
//         },
//       },
//       <String, dynamic>{
//         "id": "TRK67890",
//         "licensePlate": "EF456GH",
//         "make": "Freightliner",
//         "model": "Cascadia",
//         "year": 2024,
//         "status": "Delivered",
//         "location": <String, dynamic>{
//           "latitude": 34.0522,
//           "longitude": -118.2437,
//           "lastUpdated": "2025-11-20T13:50:00Z",
//         },
//         "driver": <String, dynamic>{
//           "id": "D6543",
//           "name": "Jane Smith",
//           "licenseNumber": "D7654321",
//         },
//         "shipmentDetails": <String, dynamic>{
//           "shipmentId": "SHP67891",
//           "cargoWeightLbs": 40000,
//           "hazardousMaterials": true,
//           "origin": "Mumbai",
//           "destination": "Delhi",
//           // No inDateTime for initial load, will be null
//         },
//       },
//     ];
//
//     for (final Map<String, dynamic> truckMap in jsonData) {
//       _trucks.add(Truck.fromJson(truckMap));
//     }
//   }
//
//   // Getter for trucks, returning an unmodifiable list
//   List<Truck> get trucks => List<Truck>.unmodifiable(_trucks);
//
//   /// Updates the gross weight for a specific truck's shipment details.
//   void updateTruckShipmentGrossWeight(
//       String truckId,
//       double newWeightKg,
//       DateTime inDateTime, // Added inDateTime parameter
//       ) {
//     final int index = _trucks.indexWhere((Truck truck) => truck.id == truckId);
//     if (index != -1) {
//       final Truck oldTruck = _trucks[index];
//       if (oldTruck.shipmentDetails != null) {
//         final ShipmentDetails updatedShipmentDetails = oldTruck.shipmentDetails!
//             .copyWith(
//           grossWeightKg: newWeightKg,
//           inDateTime: inDateTime, // Update inDateTime
//         );
//         final Truck updatedTruck = oldTruck.copyWith(
//           shipmentDetails: updatedShipmentDetails,
//         );
//         _trucks[index] = updatedTruck;
//         notifyListeners(); // Notify listeners that the data has changed
//       }
//     }
//   }
//
//   /// Updates the gross OUT weight for a specific truck's shipment details.
//   void updateTruckShipmentGrossOutWeight(
//       String truckId,
//       double newOutWeightKg,
//       DateTime outDateTime,
//       ) {
//     final int index = _trucks.indexWhere((Truck truck) => truck.id == truckId);
//     if (index != -1) {
//       final Truck oldTruck = _trucks[index];
//       if (oldTruck.shipmentDetails != null) {
//         final ShipmentDetails updatedShipmentDetails = oldTruck.shipmentDetails!
//             .copyWith(
//           grossOutWeightKg: newOutWeightKg,
//           outDateTime: outDateTime,
//         );
//         final Truck updatedTruck = oldTruck.copyWith(
//           shipmentDetails: updatedShipmentDetails,
//         );
//         _trucks[index] = updatedTruck;
//         notifyListeners(); // Notify listeners that the data has changed
//       }
//     }
//   }
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider<TruckDataProvider>(
//       create: (BuildContext context) => TruckDataProvider(),
//       builder: (BuildContext context, Widget? child) => MaterialApp(
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           primarySwatch: Colors.blueGrey,
//           visualDensity: VisualDensity.adaptivePlatformDensity,
//           colorScheme: ColorScheme.fromSwatch(
//             primarySwatch: Colors.blueGrey,
//           ).copyWith(secondary: Colors.teal),
//           appBarTheme: const AppBarTheme(
//             backgroundColor: Color(0xFF0D47A1), // Darker blue for app bars
//             foregroundColor: Colors.white,
//           ),
//         ),
//         home: const HomeScreen(),
//       ),
//     );
//   }
// }
//
// /// A widget to display a single detail row for a truck.
// class TruckDetailRow extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//
//   const TruckDetailRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           // Changed icon color to primary color for better visibility
//           Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20.0),
//           const SizedBox(width: 12.0),
//           Text(
//             '$label: ',
//             style: Theme.of(
//               context,
//             ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: Theme.of(context).textTheme.bodyLarge,
//               overflow: TextOverflow.ellipsis,
//               maxLines: 2, // Allow more lines for longer values
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// A custom card widget to display individual truck details with an improved style.
// class TruckCard extends StatelessWidget {
//   final Truck truck;
//
//   const TruckCard({required this.truck, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final TextTheme textTheme = Theme.of(context).textTheme;
//     final ColorScheme colorScheme = Theme.of(context).colorScheme;
//
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       elevation: 8.0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
//       clipBehavior: Clip.antiAlias,
//       child: InkWell(
//         onTap: () {
//           Navigator.push<void>(
//             context,
//             MaterialPageRoute<void>(
//               builder: (BuildContext context) =>
//                   TruckDetailsScreen(truck: truck),
//             ),
//           );
//         },
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             // Placeholder image at the top of the card
//             Image.network(
//               'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
//               height: 130, // Adjusted image height to fit within card
//               width: double.infinity,
//               fit: BoxFit.cover,
//               semanticLabel: 'Image of a truck',
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 16.0,
//                 vertical: 12.0,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: <Widget>[
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: <Widget>[
//                       Expanded(
//                         child: Text(
//                           '${truck.make} ${truck.model}',
//                           style: textTheme.titleLarge?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: colorScheme.onSurface,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       const SizedBox(width: 8.0),
//                       Text(
//                         'License: ${truck.licensePlate}',
//                         style: textTheme.titleSmall?.copyWith(
//                           color: colorScheme.secondary,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textAlign: TextAlign.end,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12.0),
//                   const Divider(height: 1),
//                   const SizedBox(height: 12.0),
//                   TruckDetailRow(
//                     icon: Icons.info_outline,
//                     label: 'Status',
//                     value: truck.status,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// A widget to display a title for a section in details screens.
// /// Modified to fit inside a card.
// class DetailsSectionCard extends StatelessWidget {
//   final String title;
//   final List<Widget> children;
//   final Widget? trailing; // Added an optional trailing widget
//
//   const DetailsSectionCard({
//     required this.title,
//     required this.children,
//     this.trailing, // Initialize the trailing widget
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8.0),
//       elevation: 4.0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: <Widget>[
//                 Text(
//                   title,
//                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     // Changed headline color to secondary color for distinction
//                     color: Theme.of(context).colorScheme.secondary,
//                   ),
//                 ),
//                 if (trailing != null) trailing!,
//               ],
//             ),
//             const Divider(height: 24, thickness: 1),
//             ...children,
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// Type definition for the callback when weighbridge data is saved.
// typedef WeighbridgeSaveCallback =
// void Function(String truckId, double weightKg, DateTime capturedDateTime);
//
// /// A dialog to display weighbridge data.
// class WeighbridgeDataDialog extends StatelessWidget {
//   final String deviceName;
//   final double weightKg;
//   final String truckId;
//   final DateTime capturedDateTime;
//   final WeighbridgeSaveCallback onSave; // New callback for saving data
//
//   const WeighbridgeDataDialog({
//     required this.deviceName,
//     required this.weightKg,
//     required this.truckId,
//     required this.capturedDateTime,
//     required this.onSave, // Initialize onSave
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Weighbridge Data'),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           Row(
//             children: <Widget>[
//               Text(
//                 'Device Name: ',
//                 style: Theme.of(
//                   context,
//                 ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               Text(deviceName),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: <Widget>[
//               Text(
//                 'Weight (kg): ',
//                 style: Theme.of(
//                   context,
//                 ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               Text(weightKg.toStringAsFixed(2)),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: <Widget>[
//               Text(
//                 'Date/Time: ',
//                 style: Theme.of(
//                   context,
//                 ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               Text(DateFormat.yMd().add_Hms().format(capturedDateTime)),
//             ],
//           ),
//         ],
//       ),
//       actions: <Widget>[
//         // The original "Save" button now triggers the data update
//         TextButton(
//           onPressed: () {
//             // Use the provided onSave callback to update the data
//             onSave(truckId, weightKg, capturedDateTime);
//             Navigator.of(context).pop(); // Close the dialog
//           },
//           child: const Text('Save'),
//         ),
//       ],
//     );
//   }
// }
//
// /// A dialog to show when a Bluetooth device is found.
// class BluetoothDeviceFoundDialog extends StatelessWidget {
//   final String deviceName;
//   final String truckId;
//   final WeighbridgeSaveCallback onSave; // New callback for saving data
//
//   const BluetoothDeviceFoundDialog({
//     required this.deviceName,
//     required this.truckId,
//     required this.onSave, // Initialize onSave
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Serial Port Connection'),
//       content: Text('Found device: $deviceName\n\nWould you like to connect?'),
//       actions: <Widget>[
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(); // Close the dialog
//           },
//           child: const Text('Close'),
//         ),
//         ElevatedButton(
//           onPressed: () {
//             Navigator.of(context).pop(); // Close BluetoothDeviceFoundDialog
//
//             final Random random = Random();
//             final double simulatedWeight =
//                 10000.0 + random.nextDouble() * 20000.0; // Simulate 10-30 tons
//             final DateTime now =
//             DateTime.now(); // Capture current date and time
//
//             showDialog<void>(
//               context: context,
//               builder: (BuildContext dialogContext) {
//                 return WeighbridgeDataDialog(
//                   deviceName: deviceName,
//                   weightKg: simulatedWeight,
//                   truckId: truckId,
//                   capturedDateTime: now,
//                   onSave: onSave, // Pass the onSave callback
//                 );
//               },
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             foregroundColor: Theme.of(context).colorScheme.onPrimary,
//             backgroundColor: const Color(
//               0xFF0D47A1,
//             ), // Changed to app bar color
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8.0),
//             ),
//           ),
//           child: const Text('Connect'),
//         ),
//       ],
//     );
//   }
// }
//
// /// A dialog to prompt the user to connect to a serial port, with a loading state.
// class SerialPortConnectDialog extends StatefulWidget {
//   final String truckId;
//   final WeighbridgeSaveCallback onSave; // New callback for saving data
//
//   const SerialPortConnectDialog({
//     required this.truckId,
//     required this.onSave, // Initialize onSave
//     super.key,
//   });
//
//   @override
//   State<SerialPortConnectDialog> createState() =>
//       _SerialPortConnectDialogState();
// }
//
// class _SerialPortConnectDialogState extends State<SerialPortConnectDialog> {
//   bool _isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Serial Port Connection'),
//       content: _isLoading
//           ? const Column(
//         mainAxisSize: MainAxisSize.min,
//         children: <Widget>[
//           CircularProgressIndicator(),
//           SizedBox(height: 16),
//           Text('Searching for Bluetooth weighbridge device...'),
//         ],
//       )
//           : const Text('Connect to Serial Port.'),
//       actions: <Widget>[
//         TextButton(
//           onPressed: _isLoading
//               ? null // Disable while loading
//               : () {
//             Navigator.of(context).pop(); // Close the dialog
//           },
//           child: const Text('Cancel'),
//         ),
//         ElevatedButton(
//           onPressed: _isLoading
//               ? null // Disable while loading
//               : () async {
//             setState(() {
//               _isLoading = true;
//             });
//
//             // Simulate a 3-second search for a Bluetooth device
//             await Future<void>.delayed(const Duration(seconds: 3));
//
//             if (!mounted) {
//               return; // Widget is no longer in the tree, do nothing.
//             }
//
//             // Dismiss the current dialog
//             Navigator.of(context).pop();
//
//             // Show the Bluetooth device found dialog
//             showDialog<void>(
//               context: context,
//               barrierDismissible: false, // User must tap OK to dismiss
//               builder: (BuildContext dialogContext) {
//                 return BluetoothDeviceFoundDialog(
//                   deviceName: 'Weighbridge BT Scale 1002',
//                   truckId: widget.truckId,
//                   onSave: widget.onSave, // Pass the onSave callback
//                 );
//               },
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             foregroundColor: Theme.of(context).colorScheme.onPrimary,
//             backgroundColor: const Color(0xFF0D47A1),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8.0),
//             ),
//           ),
//           child: _isLoading
//               ? const SizedBox(
//             width: 20,
//             height: 20,
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//             ),
//           )
//               : const Text('Connect'),
//         ),
//       ],
//     );
//   }
// }
//
// /// The screen to display detailed information about a single truck.
// class TruckDetailsScreen extends StatelessWidget {
//   final Truck truck;
//
//   const TruckDetailsScreen({required this.truck, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: NestedScrollView(
//         headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//           return <Widget>[
//             SliverAppBar(
//               expandedHeight: 250.0,
//               floating: false,
//               pinned: true,
//               flexibleSpace: FlexibleSpaceBar(
//                 centerTitle: true,
//                 title: Text(
//                   '${truck.make} ${truck.model}',
//                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     shadows: const <Shadow>[
//                       Shadow(
//                         offset: Offset(0.0, 1.0),
//                         blurRadius: 3.0,
//                         color: Color.fromRGBO(0, 0, 0, 0.7),
//                       ),
//                     ],
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 background: Image.network(
//                   'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
//                   fit: BoxFit.cover,
//                   semanticLabel: 'Detailed view of a truck',
//                   colorBlendMode: BlendMode.darken,
//                   color: const Color.fromRGBO(0, 0, 0, 0.3),
//                 ),
//               ),
//             ),
//           ];
//         },
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               DetailsSectionCard(
//                 title: 'General Information',
//                 children: <Widget>[
//                   TruckDetailRow(
//                     icon: Icons.credit_card,
//                     label: 'License Plate',
//                     value: truck.licensePlate,
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.calendar_today,
//                     label: 'Year',
//                     value: truck.year.toString(),
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.construction,
//                     label: 'Make',
//                     value: truck.make,
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.category,
//                     label: 'Model',
//                     value: truck.model,
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.local_shipping,
//                     label: 'Status',
//                     value: truck.status,
//                   ),
//                 ],
//               ),
//               DetailsSectionCard(
//                 title: 'Current Location',
//                 children: <Widget>[
//                   TruckDetailRow(
//                     icon: Icons.location_on,
//                     label: 'Latitude',
//                     value: truck.location.latitude.toStringAsFixed(4),
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.location_on,
//                     label: 'Longitude',
//                     value: truck.location.longitude.toStringAsFixed(4),
//                   ),
//                   TruckDetailRow(
//                     icon: Icons.access_time,
//                     label: 'Last Updated',
//                     value: DateFormat.yMd().add_Hms().format(
//                       truck.location.lastUpdated.toLocal(),
//                     ),
//                   ),
//                 ],
//               ),
//               if (truck.driver != null)
//                 DetailsSectionCard(
//                   title: 'Driver Information',
//                   children: <Widget>[
//                     TruckDetailRow(
//                       icon: Icons.person,
//                       label: 'Name',
//                       value: truck.driver!.name,
//                     ),
//                     TruckDetailRow(
//                       icon: Icons.badge,
//                       label: 'License',
//                       value: truck.driver!.licenseNumber,
//                     ),
//                   ],
//                 ),
//               if (truck.shipmentDetails != null)
//                 Consumer<TruckDataProvider>(
//                   builder: (BuildContext context, TruckDataProvider truckData, Widget? child) {
//                     // Fetch the most current truck details from the provider
//                     // as the 'truck' passed to the screen is immutable and might be outdated.
//                     final Truck? currentTruck = truckData.trucks
//                         .firstWhereOrNull((Truck t) => t.id == truck.id);
//                     final ShipmentDetails? shipmentDetails =
//                         currentTruck?.shipmentDetails;
//
//                     if (shipmentDetails == null) {
//                       return const SizedBox.shrink(); // Should not happen if outer condition is met
//                     }
//
//                     return DetailsSectionCard(
//                       title: 'Shipment Details',
//                       // Removed trailing widget from here
//                       children: <Widget>[
//                         TruckDetailRow(
//                           icon: Icons.local_shipping,
//                           label: 'Shipment ID',
//                           value: shipmentDetails.shipmentId,
//                         ),
//                         TruckDetailRow(
//                           icon: Icons.flag,
//                           label: 'Origin',
//                           value: shipmentDetails.origin,
//                         ),
//                         TruckDetailRow(
//                           icon: Icons.flag_circle,
//                           label: 'Destination',
//                           value: shipmentDetails.destination,
//                         ),
//                         if (shipmentDetails.grossWeightKg !=
//                             null) // Conditionally display gross weight
//                           TruckDetailRow(
//                             icon: Icons.monitor_weight, // Appropriate icon
//                             label: 'Gross Weight',
//                             value:
//                             '${shipmentDetails.grossWeightKg!.toStringAsFixed(2)} kg',
//                           ),
//                         if (shipmentDetails.inDateTime !=
//                             null) // Conditionally display in date and time
//                           TruckDetailRow(
//                             icon: Icons.date_range, // Icon for date and time
//                             label: 'IN Date/Time',
//                             value: DateFormat.yMd().add_Hms().format(
//                               shipmentDetails.inDateTime!.toLocal(),
//                             ),
//                           ),
//
//
//                         // New: Display Tare Weight if OUT weight is recorded
//                         if (shipmentDetails.grossOutWeightKg != null)
//                           TruckDetailRow(
//                             icon: Icons.balance, // Icon for Tare weight
//                             label: 'Tare Weight',
//                             value:
//                             '${shipmentDetails.grossOutWeightKg!.toStringAsFixed(2)} kg',
//                           ),
//                         if (shipmentDetails.outDateTime !=
//                             null) // Conditionally display OUT date and time
//                           TruckDetailRow(
//                             icon:
//                             Icons.exit_to_app, // Icon for OUT date and time
//                             label: 'OUT Date/Time',
//                             value: DateFormat.yMd().add_Hms().format(
//                               shipmentDetails.outDateTime!.toLocal(),
//                             ),
//                           ),
//                         // New: Display Net Cargo Weight if both IN and OUT weights are recorded
//                         if (shipmentDetails.grossWeightKg != null &&
//                             shipmentDetails.grossOutWeightKg != null)
//                           TruckDetailRow(
//                             icon:
//                             Icons.inventory_2, // Icon for Net Cargo weight
//                             label: 'Net Cargo Weight',
//                             value:
//                             '${(shipmentDetails.grossWeightKg! - shipmentDetails.grossOutWeightKg!).toStringAsFixed(2)} kg',
//                           ),
//                         const SizedBox(
//                           height: 16,
//                         ), // Add spacing before buttons
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: <Widget>[
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: () {
//                                   // Define the callback for IN Weight
//                                   final WeighbridgeSaveCallback onSaveIn =
//                                       (
//                                       String truckId,
//                                       double weightKg,
//                                       DateTime capturedDateTime,
//                                       ) => truckData
//                                       .updateTruckShipmentGrossWeight(
//                                     truckId,
//                                     weightKg,
//                                     capturedDateTime,
//                                   );
//
//                                   // Show the serial port connection dialog for IN Weight
//                                   showDialog<void>(
//                                     context: context,
//                                     builder: (BuildContext dialogContext) {
//                                       return SerialPortConnectDialog(
//                                         truckId: truck.id,
//                                         onSave:
//                                         onSaveIn, // Pass IN weight callback
//                                       );
//                                     },
//                                   );
//                                 },
//                                 icon: const Icon(Icons.scale),
//                                 label: const Text('IN Weight'),
//                                 style: ElevatedButton.styleFrom(
//                                   foregroundColor: Theme.of(
//                                     context,
//                                   ).colorScheme.onPrimary,
//                                   backgroundColor: const Color(
//                                     0xFF0D47A1,
//                                   ), // Changed to app bar color
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 8), // Spacer between buttons
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: () {
//                                   // Define the callback for OUT Weight
//                                   final WeighbridgeSaveCallback onSaveOut =
//                                       (
//                                       String truckId,
//                                       double weightKg,
//                                       DateTime capturedDateTime,
//                                       ) => truckData
//                                       .updateTruckShipmentGrossOutWeight(
//                                     truckId,
//                                     weightKg,
//                                     capturedDateTime,
//                                   );
//
//                                   // Show the serial port connection dialog for OUT Weight
//                                   showDialog<void>(
//                                     context: context,
//                                     builder: (BuildContext dialogContext) {
//                                       return SerialPortConnectDialog(
//                                         truckId: truck.id,
//                                         onSave:
//                                         onSaveOut, // Pass OUT weight callback
//                                       );
//                                     },
//                                   );
//                                 },
//                                 icon: const Icon(
//                                   Icons.scale_outlined,
//                                 ), // Different icon for OUT
//                                 label: const Text('OUT Weight'),
//                                 style: ElevatedButton.styleFrom(
//                                   foregroundColor: Theme.of(
//                                     context,
//                                   ).colorScheme.onPrimary,
//                                   backgroundColor: Theme.of(context)
//                                       .colorScheme
//                                       .secondary, // Secondary color for OUT button
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//               const SizedBox(height: 20.0), // Add some space at the bottom
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// The home screen of the application, displaying a list of trucks.
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Weighbridge Home'), elevation: 0),
//       body: Consumer<TruckDataProvider>(
//         builder:
//             (BuildContext context, TruckDataProvider truckData, Widget? child) {
//           final List<Truck> trucks = truckData.trucks;
//           if (trucks.isEmpty) {
//             return const Center(
//               child: Text(
//                 'No trucks available in the catalog.',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//             );
//           }
//           return ListView.builder(
//             itemCount: trucks.length,
//             padding: const EdgeInsets.symmetric(vertical: 10.0),
//             itemBuilder: (BuildContext context, int index) {
//               return TruckCard(truck: trucks[index]);
//             },
//           );
//         },
//       ),
//     );
//   }
// }
