// import 'package:flutter/material.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Weighbridge Home'),
//         backgroundColor: const Color(0xFF0D47A1),
//         foregroundColor: Colors.white,
//       ),
//       body: const Center(
//         child: Padding(
//           padding: EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
//               SizedBox(height: 20),
//               Text(
//                 'Welcome to Weighbridge Operations!',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 10),
//               Text(
//                 'Data loaded successfully. You can now manage your operations.',
//                 style: TextStyle(fontSize: 16, color: Colors.black54),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'DataModel/DataModel.dart';
import 'DataModel/TruckDataProvider.dart';
import 'DetailsScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weighbridge Home'),
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<TruckDataProvider>(
        builder:
            (BuildContext context, TruckDataProvider truckData, Widget? child) {
          final List<Truck> trucks = truckData.trucks;
          if (trucks.isEmpty) {
            return const Center(
              child: Text(
                'No trucks available in the catalog.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            itemCount: trucks.length,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            itemBuilder: (BuildContext context, int index) {
              return TruckCard(truck: trucks[index]);
            },
          );
        },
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
  return Row(
    children: <Widget>[
      Icon(icon, color: Theme.of(context).colorScheme.secondary, size: 20.0),
      const SizedBox(width: 12.0),
      Text(
        '$label: ',
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      Expanded(
        child: Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ),
    ],
  );
}
}

/// A custom card widget to display individual truck details with an improved style.
class TruckCard extends StatelessWidget {
  final Truck truck;

  const TruckCard({required this.truck, super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 8.0,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  TruckDetailsScreen(truck: truck),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Placeholder image at the top of the card
            Image.network(
              'https://www.shutterstock.com/image-vector/flat-loaded-trailer-truck-on-260nw-2271349279.jpg',
              height: 130, // Adjusted image height to fit within card
              width: double.infinity,
              fit: BoxFit.cover,
              semanticLabel: 'Image of a truck',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0), // Adjusted vertical padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          '${truck.make} ${truck.model}',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        'License: ${truck.licensePlate}',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.secondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  const Divider(height: 1),
                  const SizedBox(height: 12.0),
                  TruckDetailRow(
                      icon: Icons.info_outline,
                      label: 'Status',
                      value: truck.status),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
