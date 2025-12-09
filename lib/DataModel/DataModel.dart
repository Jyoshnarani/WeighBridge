class Location {
  final double latitude;
  final double longitude;
  final DateTime lastUpdated;

  Location({
    required this.latitude,
    required this.longitude,
    required this.lastUpdated,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );
  }
}


/// Data model for a truck driver.
class Driver {
  final String id;
  final String name;
  final String licenseNumber;

  Driver({
    required this.id,
    required this.name,
    required this.licenseNumber,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'] as String,
      name: json['name'] as String,
      licenseNumber: json['licenseNumber'] as String,
    );
  }
}


/// Data model for a single truck.
class Truck {
  final String id;
  final String licensePlate;
  final String make;
  final String model;
  final int year;
  final String status;
  final Location location;
  final Driver? driver;
  final ShipmentDetails? shipmentDetails;

  Truck({
    required this.id,
    required this.licensePlate,
    required this.make,
    required this.model,
    required this.year,
    required this.status,
    required this.location,
    this.driver,
    this.shipmentDetails,
  });

  // Method to create a new Truck instance with updated values
  Truck copyWith({
    String? id,
    String? licensePlate,
    String? make,
    String? model,
    int? year,
    String? status,
    Location? location,
    Driver? driver,
    ShipmentDetails? shipmentDetails,
  }) {
    return Truck(
      id: id ?? this.id,
      licensePlate: licensePlate ?? this.licensePlate,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      status: status ?? this.status,
      location: location ?? this.location,
      driver: driver ?? this.driver,
      shipmentDetails: shipmentDetails ?? this.shipmentDetails,
    );
  }

  factory Truck.fromJson(Map<String, dynamic> json) {
    return Truck(
      id: json['id'] as String,
      licensePlate: json['licensePlate'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      year: (json['year'] as num).toInt(),
      status: json['status'] as String,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      driver: json['driver'] != null
          ? Driver.fromJson(json['driver'] as Map<String, dynamic>)
          : null,
      shipmentDetails: json['shipmentDetails'] != null
          ? ShipmentDetails.fromJson(
        json['shipmentDetails'] as Map<String, dynamic>,
      )
          : null,
    );
  }
}

/// Data model for shipment details associated with a truck.
class ShipmentDetails {
  final String shipmentId;
  final int cargoWeightLbs;
  final bool hazardousMaterials;
  final String origin;
  final String destination;
  final double? grossWeightKg;
  final DateTime? inDateTime;
  final double? grossOutWeightKg; // New field for "Out" gross weight
  final DateTime? outDateTime; // New field for "Out" date and time

  ShipmentDetails({
    required this.shipmentId,
    required this.cargoWeightLbs,
    required this.hazardousMaterials,
    required this.origin,
    required this.destination,
    this.grossWeightKg,
    this.inDateTime,
    this.grossOutWeightKg, // Initialize new field
    this.outDateTime, // Initialize new field
  });

  // Method to create a new ShipmentDetails instance with updated values
  ShipmentDetails copyWith({
    String? shipmentId,
    int? cargoWeightLbs,
    bool? hazardousMaterials,
    String? origin,
    String? destination,
    double? grossWeightKg,
    DateTime? inDateTime,
    double? grossOutWeightKg, // Add to copyWith
    DateTime? outDateTime, // Add to copyWith
  }) {
    return ShipmentDetails(
      shipmentId: shipmentId ?? this.shipmentId,
      cargoWeightLbs: cargoWeightLbs ?? this.cargoWeightLbs,
      hazardousMaterials: hazardousMaterials ?? this.hazardousMaterials,
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      grossWeightKg: grossWeightKg ?? this.grossWeightKg,
      inDateTime: inDateTime ?? this.inDateTime,
      grossOutWeightKg: grossOutWeightKg ?? this.grossOutWeightKg,
      outDateTime: outDateTime ?? this.outDateTime,
    );
  }

  factory ShipmentDetails.fromJson(Map<String, dynamic> json) {
    return ShipmentDetails(
      shipmentId: json['shipmentId'] as String,
      cargoWeightLbs: (json['cargoWeightLbs'] as num).toInt(),
      hazardousMaterials: json['hazardousMaterials'] as bool,
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      grossWeightKg: (json['grossWeightKg'] as num?)?.toDouble(),
      inDateTime: json['inDateTime'] != null
          ? DateTime.parse(json['inDateTime'] as String)
          : null,
      grossOutWeightKg: (json['grossOutWeightKg'] as num?)
          ?.toDouble(), // Handle new field
      outDateTime: json['outDateTime'] != null
          ? DateTime.parse(json['outDateTime'] as String)
          : null, // Handle new field
    );
  }
}