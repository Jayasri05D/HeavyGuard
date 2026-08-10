// import 'package:flutter/material.dart';

// class ResultScreen extends StatelessWidget {
//   const ResultScreen({super.key});

//   Widget buildCard(
//     String title,
//     String value,
//     Color color,
//     IconData icon,
//   ) {
//     return Card(
//       child: SizedBox(
//         width: 160,
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               Icon(icon, color: color),

//               const SizedBox(height: 10),

//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 8),

//               Text(
//                 value,
//                 style: TextStyle(
//                   color: color,
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Analysis Result"),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Wrap(
//               spacing: 10,
//               runSpacing: 10,
//               children: [
//                 buildCard(
//                   "HMPI",
//                   "0.82",
//                   Colors.red,
//                   Icons.warning,
//                 ),
//                 buildCard(
//                   "HPI",
//                   "72",
//                   Colors.orange,
//                   Icons.analytics,
//                 ),
//                 buildCard(
//                   "HEI",
//                   "1.1",
//                   Colors.green,
//                   Icons.water_drop,
//                 ),
//                 buildCard(
//                   "CD",
//                   "0.9",
//                   Colors.blue,
//                   Icons.calculate,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 25),

//             const Card(
//               child: ListTile(
//                 leading: Icon(
//                   Icons.check_circle,
//                   color: Colors.green,
//                 ),
//                 title: Text("WHO Standard"),
//                 trailing: Text("PASS"),
//               ),
//             ),

//             const Card(
//               child: ListTile(
//                 leading: Icon(
//                   Icons.cancel,
//                   color: Colors.red,
//                 ),
//                 title: Text("BIS Standard"),
//                 trailing: Text("FAIL"),
//               ),
//             ),

//             const Card(
//               child: ListTile(
//                 leading: Icon(
//                   Icons.check_circle,
//                   color: Colors.green,
//                 ),
//                 title: Text("EPA Standard"),
//                 trailing: Text("PASS"),
//               ),
//             ),
//           ],
//         ),
//       ),
    
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:heavyguard/models/index_response.dart';
import '../../routes/app_routes.dart';

class ResultScreen extends StatelessWidget {
  final IndexResponse response;

  const ResultScreen({
    super.key,
    required this.response,
  });

  Widget buildCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Card(
      elevation: 2,
      child: SizedBox(
        width: 160,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                icon,
                color: color,
                size: 32,
              ),

              const SizedBox(height: 10),

              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStatusCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: color,
        ),
        title: Text(title),
        trailing: Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Analysis Result"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [

                buildCard(
                  "HMPI",
                  response.hmpi.toStringAsFixed(2),
                  Colors.red,
                  Icons.warning,
                ),

                buildCard(
                  "HPI",
                  response.hpi.toStringAsFixed(2),
                  Colors.orange,
                  Icons.analytics,
                ),

                buildCard(
                  "HEI",
                  response.hei.toStringAsFixed(2),
                  Colors.green,
                  Icons.water_drop,
                ),

                buildCard(
                  "WQI",
                  response.wqi.toStringAsFixed(2),
                  Colors.blue,
                  Icons.calculate,
                ),

              ],
            ),

            const SizedBox(height: 25),

            buildStatusCard(
              "Water Quality",
              response.waterQuality,
              Colors.green,
              Icons.water,
            ),

            buildStatusCard(
              "Risk Level",
              response.riskLevel,
              Colors.red,
              Icons.warning,
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.home,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text("Back to Dashboard"),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.reports,
                  );
                },
                icon: const Icon(Icons.description),
                label: const Text("View Reports"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}