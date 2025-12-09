import 'package:flutter/cupertino.dart';

import 'DataModel.dart';


/// A [ChangeNotifier] that manages a list of [Truck] objects.
///
/// This class provides the truck data to the UI and can be extended
/// to include methods for modifying the list (e.g., adding, removing trucks).
class TruckDataProvider extends ChangeNotifier {
  final List<Truck> _trucks = <Truck>[];

  TruckDataProvider() {
    _loadTruckData();
  }

  void _loadTruckData() {
    final List<Map<String, dynamic>> jsonData = <Map<String, dynamic>>[
      <String, dynamic>{
        "id": "TRK12345",
        "licensePlate": "AB123CD",
        "make": "Volvo",
        "model": "VNL 760",
        "year": 2022,
        "status": "Arrived",
        "location": <String, dynamic>{
          "latitude": 40.7128,
          "longitude": -74.0060,
          "lastUpdated": "2025-11-20T13:45:00Z",
        },
        "driver": <String, dynamic>{
          "id": "DRV9876",
          "name": "John Doe",
          "licenseNumber": "D1234567",
        },
        "shipmentDetails": <String, dynamic>{
          "shipmentId": "SHP67890",
          "cargoWeightLbs": 35000,
          "hazardousMaterials": false,
          "origin": "Mumbai",
          "destination": "delhi",
          // No inDateTime for initial load, will be null
        },
      },
      <String, dynamic>{
        "id": "TRK67890",
        "licensePlate": "EF456GH",
        "make": "Freightliner",
        "model": "Cascadia",
        "year": 2024,
        "status": "Delivered",
        "location": <String, dynamic>{
          "latitude": 34.0522,
          "longitude": -118.2437,
          "lastUpdated": "2025-11-20T13:50:00Z",
        },
        "driver": <String, dynamic>{
          "id": "D6543",
          "name": "Jane Smith",
          "licenseNumber": "D7654321",
        },
        "shipmentDetails": <String, dynamic>{
          "shipmentId": "SHP67891",
          "cargoWeightLbs": 40000,
          "hazardousMaterials": true,
          "origin": "Mumbai",
          "destination": "Delhi",
          // No inDateTime for initial load, will be null
        },
      },
    ];

    for (final Map<String, dynamic> truckMap in jsonData) {
      _trucks.add(Truck.fromJson(truckMap));
    }
  }

  // Getter for trucks, returning an unmodifiable list
  List<Truck> get trucks => List<Truck>.unmodifiable(_trucks);

  /// Updates the gross weight for a specific truck's shipment details.
  void updateTruckShipmentGrossWeight(
      String truckId,
      double newWeightKg,
      DateTime inDateTime, // Added inDateTime parameter
      ) {
    final int index = _trucks.indexWhere((Truck truck) => truck.id == truckId);
    if (index != -1) {
      final Truck oldTruck = _trucks[index];
      if (oldTruck.shipmentDetails != null) {
        final ShipmentDetails updatedShipmentDetails = oldTruck.shipmentDetails!
            .copyWith(
          grossWeightKg: newWeightKg,
          inDateTime: inDateTime, // Update inDateTime
        );
        final Truck updatedTruck = oldTruck.copyWith(
          shipmentDetails: updatedShipmentDetails,
        );
        _trucks[index] = updatedTruck;
        notifyListeners(); // Notify listeners that the data has changed
      }
    }
  }

  /// Updates the gross OUT weight for a specific truck's shipment details.
  void updateTruckShipmentGrossOutWeight(
      String truckId,
      double newOutWeightKg,
      DateTime outDateTime,
      ) {
    final int index = _trucks.indexWhere((Truck truck) => truck.id == truckId);
    if (index != -1) {
      final Truck oldTruck = _trucks[index];
      if (oldTruck.shipmentDetails != null) {
        final ShipmentDetails updatedShipmentDetails = oldTruck.shipmentDetails!
            .copyWith(
          grossOutWeightKg: newOutWeightKg,
          outDateTime: outDateTime,
        );
        final Truck updatedTruck = oldTruck.copyWith(
          shipmentDetails: updatedShipmentDetails,
        );
        _trucks[index] = updatedTruck;
        notifyListeners(); // Notify listeners that the data has changed
      }
    }
  }
}