// // import 'package:flutter/material.dart';
// // import 'package:heavyguard/routes/app_routes.dart';

// // class ParameterScreen extends StatelessWidget {
// //   const ParameterScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Extracted Parameters"),
// //       ),

// //       body: ListView(
// //         children: const [

// //           ListTile(
// //             title: Text("Arsenic"),
// //             trailing: Text("0.03 mg/L"),
// //           ),

// //           ListTile(
// //             title: Text("Lead"),
// //             trailing: Text("0.04 mg/L"),
// //           ),

// //           ListTile(
// //             title: Text("Iron"),
// //             trailing: Text("1.2 mg/L"),
// //           ),

// //           ListTile(
// //             title: Text("Copper"),
// //             trailing: Text("0.12 mg/L"),
// //           ),

// //           ListTile(
// //             title: Text("Chromium"),
// //             trailing: Text("0.01 mg/L"),
// //           ),
// //         ],
// //       ),
// //       floatingActionButton: FloatingActionButton.extended(

// // onPressed: (){

// // Navigator.pushNamed(
// // context,
// // AppRoutes.result,
// // );

// // },

// // label: const Text("Compute"),

// // icon: const Icon(Icons.analytics),

// // ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:heavyguard/models/index_response.dart';
// import 'package:heavyguard/models/water_sample_request.dart';
// import 'package:heavyguard/screens/result/result_screen.dart';

// class ParameterScreen extends StatelessWidget {
//   final WaterSampleRequest request;
//   final IndexResponse response;

//   const ParameterScreen({
//     super.key,
//     required this.request,
//     required this.response,
//   });

//   Widget parameterTile(String parameter, String value) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       child: ListTile(
//         leading: const Icon(Icons.science),
//         title: Text(parameter),
//         trailing: Text(
//           value,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }

//   String formatValue(double value) {
//     return "${value.toStringAsFixed(4)} mg/L";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Entered Values"),
//       ),
//       body: Column(
//         children: [
//           const SizedBox(height: 15),

//           const Text(
//             "Water Sample Summary",
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),

//           const SizedBox(height: 20),

//           Expanded(
//             child: ListView(
//               children: [

//                 parameterTile(
//                   "Lead (Pb)",
//                   formatValue(request.lead),
//                 ),

//                 parameterTile(
//                   "Cadmium (Cd)",
//                   formatValue(request.cadmium),
//                 ),

//                 parameterTile(
//                   "Arsenic (As)",
//                   formatValue(request.arsenic),
//                 ),

//                 parameterTile(
//                   "Mercury (Hg)",
//                   formatValue(request.mercury),
//                 ),

//                 parameterTile(
//                   "Chromium (Cr)",
//                   formatValue(request.chromium),
//                 ),

//                 parameterTile(
//                   "Nickel (Ni)",
//                   formatValue(request.nickel),
//                 ),

//               ],
//             ),
//           ),
//         ],
//       ),

//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {

//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => ResultScreen(
//                 response: response,
//               ),
//             ),
//           );

//         },
//         icon: const Icon(Icons.calculate),
//         label: const Text("View Results"),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

import 'package:heavyguard/models/index_response.dart';
import 'package:heavyguard/models/water_sample_request.dart';
import 'package:heavyguard/screens/result/result_screen.dart';

class ParameterScreen extends StatelessWidget {
  final WaterSampleRequest request;
  final IndexResponse response;

  const ParameterScreen({
    super.key,
    required this.request,
    required this.response,
  });

  Widget parameterTile(
    String parameter,
    String value,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),
      child: ListTile(
        leading: const Icon(Icons.science),
        title: Text(parameter),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  String formatValue(double value) {
    return "${value.toStringAsFixed(4)} mg/L";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sample Values"),
      ),

      body: Column(
        children: [
          const SizedBox(height: 15),

          const Text(
            "Water Sample Summary",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Review the detected heavy metal concentrations.",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView(
              children: [
                parameterTile(
                  "Lead (Pb)",
                  formatValue(request.lead),
                ),

                parameterTile(
                  "Cadmium (Cd)",
                  formatValue(request.cadmium),
                ),

                parameterTile(
                  "Arsenic (As)",
                  formatValue(request.arsenic),
                ),

                parameterTile(
                  "Mercury (Hg)",
                  formatValue(request.mercury),
                ),

                parameterTile(
                  "Chromium (Cr)",
                  formatValue(request.chromium),
                ),

                parameterTile(
                  "Nickel (Ni)",
                  formatValue(request.nickel),
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResultScreen(
                response: response,
                request: request,
              ),
            ),
          );
        },

        icon: const Icon(
          Icons.calculate,
        ),

        label: const Text(
          "View Results",
        ),
      ),
    );
  }
}
