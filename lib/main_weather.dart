import 'package:flutter/material.dart';
//import 'package:flutter_app2/WeatherApp/app.dart';
import 'package:flutter_app2/WeatherApp/screens/home_screen.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(),
    );
  }
}


// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Weather App'),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Search Bar
//             Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: 'Enter city name',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(horizontal: 10),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 IconButton(
//                   icon: const Icon(Icons.search),
//                   onPressed: () {
//                     // TODO: Add search logic
//                   },
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // Current Weather Card
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   children: const [
//                     Text(
//                       'Kathmandu',
//                       style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                     ),
//                     Text('Wednesday, Aug 13'),
//                     SizedBox(height: 10),
//                     Icon(Icons.wb_sunny, size: 64, color: Colors.orange),
//                     SizedBox(height: 10),
//                     Text(
//                       '28°C',
//                       style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//                     ),
//                     Text('Sunny'),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Forecast List
//             Expanded(
//               child: ListView.builder(
//                 itemCount: 5, // TODO: Update with API data length
//                 itemBuilder: (context, index) {
//                   return Card(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: ListTile(
//                       leading: const Text(
//                         'Thu',
//                         style: TextStyle(fontSize: 18),
//                       ),
//                       title: const Icon(Icons.cloud, size: 32, color: Colors.grey),
//                       trailing: const Text(
//                         '26°C',
//                         style: TextStyle(fontSize: 18),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
