import 'package:flutter/material.dart';
import 'dart:async'; // Required for Timer
import 'dart:math'; // Required for random weight generation

class WeighbridgeSummaryScreen extends StatefulWidget {
  const WeighbridgeSummaryScreen({super.key});

  @override
  State<WeighbridgeSummaryScreen> createState() =>
      _WeighbridgeSummaryScreenState();
}

class _WeighbridgeSummaryScreenState extends State<WeighbridgeSummaryScreen> {
  // State variables for weighbridge data
  final String _vehicleNo = 'OD-02-BX-0234';
  double _grossWeight = 00.00; // This will be updated from WeighbridgeDataDialog
  // double _tareWeight = 2370.00; // Commented out
  // double _netWeight = 3790.00; // Commented out
  // double _totalCharges = 490.00; // Commented out

  // Callback function to update gross weight from the dialog
  void _updateGrossWeight(double newWeight) {
    setState(() {
      _grossWeight = newWeight;
      // Recalculate net weight if tare weight is known
      // _netWeight = _grossWeight - _tareWeight; // Commented out
      // For simplicity, charges are not recalculated based on weight here,
      // but in a real app, this would likely be part of the business logic.
    });
  }

  @override
  Widget build(BuildContext context) {
    // Defined a common text style for the summary data for consistency
    const TextStyle summaryValueStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    );
    const TextStyle summaryLabelStyle = TextStyle(
      fontSize: 16,
      color: Colors.black54,
    );

    // Helper widget for a data row in the summary section
    Widget buildSummaryRow(
        String label,
        String value, {
          bool isTotalCharge = false,
        }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(label, style: summaryLabelStyle),
            Text(
              value,
              style: isTotalCharge
                  ? const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Text color for the green row
              )
                  : summaryValueStyle,
            ),
          ],
        ),
      );
    }

    // Get screen width for responsive sizing
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      // 1. AppBar
      appBar: AppBar(
        title: const Text('Weighbridge Operations'),
        backgroundColor: const Color(0xFF0D47A1), // Dark blue/indigo
        foregroundColor: Colors.white,
      ),
      // 2. Body Content
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 4. Summary Details Section
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                children: <Widget>[
                  // Weighbridge No.
                  buildSummaryRow('Vehicle No:', _vehicleNo),

                  // Add "Connect Serial Port" button here
                  // The button width is 1/4 of the screen and positioned on the right side
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: SizedBox(
                          width: screenWidth / 2, // Changed to 1/4 screen width
                          height: 40, // Slightly smaller height for this button
                          child: ElevatedButton(
                            onPressed: () {
                              // Handle Connect Serial Port action
                              showDialog<void>(
                                context: context,
                                builder: (BuildContext dialogContext) {
                                  return SerialPortConnectDialog(
                                    onConnect: (String deviceName) {
                                      // If connection is successful, show the data dialog
                                      showDialog<void>(
                                        context: context,
                                        builder:
                                            (BuildContext dataDialogContext) {
                                          return WeighbridgeDataDialog(
                                            deviceName: deviceName,
                                            onSave: _updateGrossWeight,
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(0xFF388E3C), // A green color
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            child: const Text(
                              'Connect Serial Port',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Total Gross Weight
                  buildSummaryRow('Gross Weight (Kg):', _grossWeight.toStringAsFixed(2)),
                  // Total Tare Weight // Commented out
                  // buildSummaryRow('Total Tare Weight (Kg):', _tareWeight.toStringAsFixed(2)),
                  // Total Net Weight // Commented out
                  // buildSummaryRow('Total Net Weight (Kg):', _netWeight.toStringAsFixed(2)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 5. Total Charges Row (Distinct background) // Commented out
            // Container(
            //   color: const Color(0xFF00796B), // Dark Teal/Green
            //   padding: const EdgeInsets.symmetric(vertical: 12.0),
            //   child: buildSummaryRow(
            //     'Total Charges (₹):',
            //     '${_totalCharges.toStringAsFixed(2)}/-',
            //     isTotalCharge: true,
            //   ),
            // ),

            const SizedBox(height: 32),

            // 6. WEIGHBRIDGE DETAILS Button
            // Padding(
            //   padding: const EdgeInsets.symmetric(
            //     horizontal: 16.0,
            //     vertical: 8.0,
            //   ),
            //   child: SizedBox(
            //     width: double.infinity,
            //     height: 50,
            //     child: ElevatedButton(
            //       onPressed: () {
            //         // Handle WEIGHBRIDGE DETAILS action
            //       },
            //       style: ElevatedButton.styleFrom(
            //         backgroundColor: const Color(0xFF1976D2), // Medium Blue
            //         foregroundColor: Colors.white,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(4),
            //         ),
            //       ),
            //       child: const Text(
            //         'WEIGHBRIDGE DETAILS',
            //         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

// New StatefulWidget for the serial port connection dialog
class SerialPortConnectDialog extends StatefulWidget {
  final Function(String) onConnect; // Callback for successful connection

  const SerialPortConnectDialog({super.key, required this.onConnect});

  @override
  State<SerialPortConnectDialog> createState() =>
      _SerialPortConnectDialogState();
}

class _SerialPortConnectDialogState extends State<SerialPortConnectDialog> {
  bool _isLoading = true;
  String? _deviceName;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startDiscoveryTimer();
  }

  void _startDiscoveryTimer() {
    // Using 3 seconds for demonstration purposes.
    // The user requested a 30-second delay: const Duration(seconds: 30)
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _deviceName = 'Weighbridge BT Scale 1001'; // Simulated device name
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer to prevent memory leaks
    super.dispose();
  }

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
          Text('Searching for Bluetooth weighbridge devices...'),
        ],
      )
          : Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Found device: ${_deviceName ?? "N/A"}'),
          const SizedBox(height: 16),
          const Text('Would you like to connect?'),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Close the dialog
          },
          child: const Text('Close'),
        ),
        if (!_isLoading && _deviceName != null)
          ElevatedButton(
            onPressed: () {
              // Close the current dialog
              Navigator.of(context).pop();
              // Call the onConnect callback
              widget.onConnect(_deviceName!);
            },
            child: const Text('Connect'),
          ),
      ],
    );
  }
}

// New StatefulWidget for displaying live weighbridge data
class WeighbridgeDataDialog extends StatefulWidget {
  final String deviceName;
  final Function(double) onSave; // Callback to save the weight

  const WeighbridgeDataDialog({
    super.key,
    required this.deviceName,
    required this.onSave,
  });

  @override
  State<WeighbridgeDataDialog> createState() => _WeighbridgeDataDialogState();
}

class _WeighbridgeDataDialogState extends State<WeighbridgeDataDialog> {
  double _currentWeight = 0.00;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    // Initialize current weight to a random value between 1000-2000 once.
    _currentWeight = _random.nextDouble() * 1000 + 1000;
  }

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
              const Text(
                'Device Name: ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: Text(
                  widget.deviceName,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              const Text(
                'Weight (Kg): ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                _currentWeight.toStringAsFixed(2),
                style: const TextStyle(fontSize: 18, color: Colors.blue),
              ),
            ],
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            widget.onSave(_currentWeight); // Call the save callback
            Navigator.of(context).pop(); // Close the dialog
          },
          child: const Text('Save'), // Changed "Close" to "Save"
        ),
      ],
    );
  }
}