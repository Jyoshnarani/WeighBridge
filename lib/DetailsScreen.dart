import 'dart:math';
import 'package:collection/collection.dart'; // Required for firstWhereOrNull
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'DataModel/DataModel.dart';
import 'package:provider/provider.dart';
import 'DataModel/TruckDataProvider.dart';

/// The screen to display detailed information about a single truck.
class TruckDetailsScreen extends StatelessWidget {
  final Truck truck;

  const TruckDetailsScreen({required this.truck, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 250.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: Text(
                  '${truck.make} ${truck.model}',
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: const <Shadow>[
                      Shadow(
                        offset: Offset(0.0, 1.0),
                        blurRadius: 3.0,
                        color: Color.fromRGBO(0, 0, 0, 0.7),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                background: Image.network(
                  'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
                  fit: BoxFit.cover,
                  semanticLabel: 'Detailed view of a truck',
                  colorBlendMode: BlendMode.darken,
                  color: const Color.fromRGBO(0, 0, 0, 0.3),
                ),
              ),
            ),
          ];
        },
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              DetailsSectionCard(
                title: 'General Information',
                children: <Widget>[
                  TruckDetailRow(
                    icon: Icons.credit_card,
                    label: 'License Plate',
                    value: truck.licensePlate,
                  ),
                  TruckDetailRow(
                    icon: Icons.calendar_today,
                    label: 'Year',
                    value: truck.year.toString(),
                  ),
                  TruckDetailRow(
                    icon: Icons.construction,
                    label: 'Make',
                    value: truck.make,
                  ),
                  TruckDetailRow(
                    icon: Icons.category,
                    label: 'Model',
                    value: truck.model,
                  ),
                  TruckDetailRow(
                    icon: Icons.local_shipping,
                    label: 'Status',
                    value: truck.status,
                  ),
                ],
              ),
              DetailsSectionCard(
                title: 'Current Location',
                children: <Widget>[
                  TruckDetailRow(
                    icon: Icons.location_on,
                    label: 'Latitude',
                    value: truck.location.latitude.toStringAsFixed(4),
                  ),
                  TruckDetailRow(
                    icon: Icons.location_on,
                    label: 'Longitude',
                    value: truck.location.longitude.toStringAsFixed(4),
                  ),
                  TruckDetailRow(
                    icon: Icons.access_time,
                    label: 'Last Updated',
                    value: DateFormat.yMd().add_Hms().format(
                      truck.location.lastUpdated.toLocal(),
                    ),
                  ),
                ],
              ),
              if (truck.driver != null)
                DetailsSectionCard(
                  title: 'Driver Information',
                  children: <Widget>[
                    TruckDetailRow(
                      icon: Icons.person,
                      label: 'Name',
                      value: truck.driver!.name,
                    ),
                    TruckDetailRow(
                      icon: Icons.badge,
                      label: 'License',
                      value: truck.driver!.licenseNumber,
                    ),
                  ],
                ),
              if (truck.shipmentDetails != null)
                Consumer<TruckDataProvider>(
                  builder: (BuildContext context, TruckDataProvider truckData,
                      Widget? child) {
                    // Fetch the most current truck details from the provider
                    // as the 'truck' passed to the screen is immutable and might be outdated.
                    final Truck? currentTruck = truckData.trucks
                        .firstWhereOrNull((Truck t) => t.id == truck.id);
                    final ShipmentDetails? shipmentDetails =
                        currentTruck?.shipmentDetails;

                    if (shipmentDetails == null) {
                      return const SizedBox
                          .shrink(); // Should not happen if outer condition is met
                    }

                    return DetailsSectionCard(
                      title: 'Shipment Details',
                      // Removed trailing widget from here
                      children: <Widget>[
                        TruckDetailRow(
                          icon: Icons.local_shipping,
                          label: 'Shipment ID',
                          value: shipmentDetails.shipmentId,
                        ),
                        TruckDetailRow(
                          icon: Icons.flag,
                          label: 'Origin',
                          value: shipmentDetails.origin,
                        ),
                        TruckDetailRow(
                          icon: Icons.flag_circle,
                          label: 'Destination',
                          value: shipmentDetails.destination,
                        ),
                        if (shipmentDetails.grossWeightKg !=
                            null) // Conditionally display gross weight
                          TruckDetailRow(
                            icon: Icons.monitor_weight, // Appropriate icon
                            label: 'Gross Weight',
                            value:
                            '${shipmentDetails.grossWeightKg!.toStringAsFixed(
                                2)} kg',
                          ),
                        if (shipmentDetails.inDateTime !=
                            null) // Conditionally display in date and time
                          TruckDetailRow(
                            icon: Icons.date_range, // Icon for date and time
                            label: 'IN Date/Time',
                            value: DateFormat.yMd().add_Hms().format(
                              shipmentDetails.inDateTime!.toLocal(),
                            ),
                          ),


                        // New: Display Tare Weight if OUT weight is recorded
                        if (shipmentDetails.grossOutWeightKg != null)
                          TruckDetailRow(
                            icon: Icons.balance, // Icon for Tare weight
                            label: 'Tare Weight',
                            value:
                            '${shipmentDetails.grossOutWeightKg!
                                .toStringAsFixed(2)} kg',
                          ),
                        if (shipmentDetails.outDateTime !=
                            null) // Conditionally display OUT date and time
                          TruckDetailRow(
                            icon:
                            Icons.exit_to_app, // Icon for OUT date and time
                            label: 'OUT Date/Time',
                            value: DateFormat.yMd().add_Hms().format(
                              shipmentDetails.outDateTime!.toLocal(),
                            ),
                          ),
                        // New: Display Net Cargo Weight if both IN and OUT weights are recorded
                        if (shipmentDetails.grossWeightKg != null &&
                            shipmentDetails.grossOutWeightKg != null)
                          TruckDetailRow(
                            icon:
                            Icons.inventory_2, // Icon for Net Cargo weight
                            label: 'Net Cargo Weight',
                            value:
                            '${(shipmentDetails.grossWeightKg! -
                                shipmentDetails.grossOutWeightKg!)
                                .toStringAsFixed(2)} kg',
                          ),
                        const SizedBox(
                          height: 16,
                        ),
                        // Add spacing before buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  // Define the callback for IN Weight
                                  onSaveIn(String truckId,
                                      double weightKg,
                                      DateTime capturedDateTime,) =>
                                      truckData
                                          .updateTruckShipmentGrossWeight(
                                        truckId,
                                        weightKg,
                                        capturedDateTime,
                                      );

                                  // Show the serial port connection dialog for IN Weight
                                  showDialog<void>(
                                    context: context,
                                    builder: (BuildContext dialogContext) {
                                      return SerialPortConnectDialog(
                                        truckId: truck.id,
                                        onSave:
                                        onSaveIn, // Pass IN weight callback
                                      );
                                    },
                                  );
                                },
                                icon: const Icon(Icons.scale),
                                label: const Text('IN Weight'),
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Theme
                                      .of(
                                    context,
                                  )
                                      .colorScheme
                                      .onPrimary,
                                  backgroundColor: const Color(
                                    0xFF0D47A1,
                                  ), // Changed to app bar color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8), // Spacer between buttons
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  // Define the callback for OUT Weight
                                  onSaveOut(String truckId,
                                      double weightKg,
                                      DateTime capturedDateTime,) =>
                                      truckData
                                          .updateTruckShipmentGrossOutWeight(
                                        truckId,
                                        weightKg,
                                        capturedDateTime,
                                      );

                                  // Show the serial port connection dialog for OUT Weight
                                  showDialog<void>(
                                    context: context,
                                    builder: (BuildContext dialogContext) {
                                      return SerialPortConnectDialog(
                                        truckId: truck.id,
                                        onSave:
                                        onSaveOut, // Pass OUT weight callback
                                      );
                                    },
                                  );
                                },
                                icon: const Icon(
                                  Icons.scale_outlined,
                                ), // Different icon for OUT
                                label: const Text('OUT Weight'),
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Theme
                                      .of(
                                    context,
                                  )
                                      .colorScheme
                                      .onPrimary,
                                  backgroundColor: Theme
                                      .of(context)
                                      .colorScheme
                                      .secondary,
                                  // Secondary color for OUT button
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              const SizedBox(height: 20.0), // Add some space at the bottom
            ],
          ),
        ),
      ),
    );
  }


}


class DetailsSectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final Widget? trailing; // Added an optional trailing widget

  const DetailsSectionCard({
    required this.title,
    required this.children,
    this.trailing, // Initialize the trailing widget
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    // Changed headline color to secondary color for distinction
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
            const Divider(height: 24, thickness: 1),
            ...children,
          ],
        ),
      ),
    );
  }
}


/// A widget to display a single detail row for a truck.
class TruckDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const TruckDetailRow({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Changed icon color to primary color for better visibility
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20.0),
          const SizedBox(width: 12.0),
          Text(
            '$label: ',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge,
              overflow: TextOverflow.ellipsis,
              maxLines: 2, // Allow more lines for longer values
            ),
          ),
        ],
      ),
    );
  }
}


/// A dialog to prompt the user to connect to a serial port, with a loading state.
class SerialPortConnectDialog extends StatefulWidget {
  final String truckId;
  final WeighbridgeSaveCallback onSave; // New callback for saving data

  const SerialPortConnectDialog({
    required this.truckId,
    required this.onSave, // Initialize onSave
    super.key,
  });

  @override
  State<SerialPortConnectDialog> createState() =>
      _SerialPortConnectDialogState();
}

class _SerialPortConnectDialogState extends State<SerialPortConnectDialog> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Serial Port Connection'),
      content: _isLoading
          ? const Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Searching for Bluetooth weighbridge device...'),
        ],
      )
          : const Text('Connect to Serial Port.'),
      actions: <Widget>[
        TextButton(
          onPressed: _isLoading
              ? null // Disable while loading
              : () {
            Navigator.of(context).pop(); // Close the dialog
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading
              ? null // Disable while loading
              : () async {
            setState(() {
              _isLoading = true;
            });

            // Simulate a 3-second search for a Bluetooth device
            await Future<void>.delayed(const Duration(seconds: 3));

            if (!mounted) {
              return; // Widget is no longer in the tree, do nothing.
            }

            // Dismiss the current dialog
            Navigator.of(context).pop();

            // Show the Bluetooth device found dialog
            showDialog<void>(
              context: context,
              barrierDismissible: false, // User must tap OK to dismiss
              builder: (BuildContext dialogContext) {
                return BluetoothDeviceFoundDialog(
                  deviceName: 'Weighbridge BT Scale 1002',
                  truckId: widget.truckId,
                  onSave: widget.onSave, // Pass the onSave callback
                );
              },
            );
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            backgroundColor: const Color(0xFF0D47A1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: _isLoading
              ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
              : const Text('Connect'),
        ),
      ],
    );
  }
}


/// Type definition for the callback when weighbridge data is saved.
typedef WeighbridgeSaveCallback =
void Function(String truckId, double weightKg, DateTime capturedDateTime);

/// A dialog to display weighbridge data.
class WeighbridgeDataDialog extends StatelessWidget {
  final String deviceName;
  final double weightKg;
  final String truckId;
  final DateTime capturedDateTime;
  final WeighbridgeSaveCallback onSave; // New callback for saving data

  const WeighbridgeDataDialog({
    required this.deviceName,
    required this.weightKg,
    required this.truckId,
    required this.capturedDateTime,
    required this.onSave, // Initialize onSave
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Weighbridge Data'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                'Device Name: ',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(deviceName),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Text(
                'Weight (kg): ',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(weightKg.toStringAsFixed(2)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Text(
                'Date/Time: ',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(DateFormat.yMd().add_Hms().format(capturedDateTime)),
            ],
          ),
        ],
      ),
      actions: <Widget>[
        // The original "Save" button now triggers the data update
        TextButton(
          onPressed: () {
            // Use the provided onSave callback to update the data
            onSave(truckId, weightKg, capturedDateTime);
            Navigator.of(context).pop(); // Close the dialog
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

/// A dialog to show when a Bluetooth device is found.
class BluetoothDeviceFoundDialog extends StatelessWidget {
  final String deviceName;
  final String truckId;
  final WeighbridgeSaveCallback onSave; // New callback for saving data

  const BluetoothDeviceFoundDialog({
    required this.deviceName,
    required this.truckId,
    required this.onSave, // Initialize onSave
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Serial Port Connection'),
      content: Text('Found device: $deviceName\n\nWould you like to connect?'),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Close the dialog
          },
          child: const Text('Close'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop(); // Close BluetoothDeviceFoundDialog

            final Random random = Random();
            final double simulatedWeight =
                10000.0 + random.nextDouble() * 20000.0; // Simulate 10-30 tons
            final DateTime now =
            DateTime.now(); // Capture current date and time

            showDialog<void>(
              context: context,
              builder: (BuildContext dialogContext) {
                return WeighbridgeDataDialog(
                  deviceName: deviceName,
                  weightKg: simulatedWeight,
                  truckId: truckId,
                  capturedDateTime: now,
                  onSave: onSave, // Pass the onSave callback
                );
              },
            );
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            backgroundColor: const Color(
              0xFF0D47A1,
            ), // Changed to app bar color
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: const Text('Connect'),
        ),
      ],
    );
  }
}
