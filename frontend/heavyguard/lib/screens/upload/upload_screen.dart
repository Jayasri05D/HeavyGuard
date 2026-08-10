// import 'package:flutter/material.dart';
// import 'package:heavyguard/routes/app_routes.dart';

// import '../../core/constants/app_colors.dart';

// class UploadScreen extends StatelessWidget {
//   const UploadScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,

//       appBar: AppBar(
//         title: const Text("Enter the values"),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [

//             const SizedBox(height: 20),

//             Card(
//               elevation: 3,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(30),
//                 child: Column(
//                   children: [

//                     // const Icon(
//                     //   Icons.picture_as_pdf,
//                     //   size: 80,
//                     //   color: AppColors.primary,
//                     // ),

//                     const SizedBox(height: 20),

//                     const Text(
//                       "Upload Water Quality Report",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 10),

//                     // const Text(
//                     //   "Supported Format : PDF",
//                     // ),

//                     const SizedBox(height: 25),

//                     ElevatedButton.icon(
//                       onPressed: () {Navigator.pushNamed(
//     context,
//     AppRoutes.processing,
//   );},
//                       icon: const Icon(Icons.upload),
//                       label: const Text("Enter Values"),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }


//phase 1

import 'package:flutter/material.dart';
import 'package:heavyguard/core/constants/app_colors.dart';
import 'package:heavyguard/models/water_sample_request.dart';
import 'package:heavyguard/screens/processing/processing_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  // final TextEditingController locationController = TextEditingController();
  // final TextEditingController sampleController = TextEditingController();

  final TextEditingController leadController = TextEditingController();
  final TextEditingController cadmiumController = TextEditingController();
  final TextEditingController arsenicController = TextEditingController();
  final TextEditingController mercuryController = TextEditingController();
  final TextEditingController chromiumController = TextEditingController();
  final TextEditingController nickelController = TextEditingController();

  @override
  void dispose() {
    // locationController.dispose();
    // sampleController.dispose();
    leadController.dispose();
    cadmiumController.dispose();
    arsenicController.dispose();
    mercuryController.dispose();
    chromiumController.dispose();
    nickelController.dispose();
    super.dispose();
  }

  Widget buildTextField(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  double parseValue(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Manual Entry"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Enter Water Sample Details",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Fill in the heavy metal concentrations below.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // buildTextField("Location", locationController),
            // buildTextField("Sample Name", sampleController),

            buildTextField(
              "Lead (Pb) mg/L",
              leadController,
              isNumber: true,
            ),

            buildTextField(
              "Cadmium (Cd) mg/L",
              cadmiumController,
              isNumber: true,
            ),

            buildTextField(
              "Arsenic (As) mg/L",
              arsenicController,
              isNumber: true,
            ),

            buildTextField(
              "Mercury (Hg) mg/L",
              mercuryController,
              isNumber: true,
            ),

            buildTextField(
              "Chromium (Cr) mg/L",
              chromiumController,
              isNumber: true,
            ),

            buildTextField(
              "Nickel (Ni) mg/L",
              nickelController,
              isNumber: true,
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {

                  // if (locationController.text.trim().isEmpty ||
                  //     sampleController.text.trim().isEmpty) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     const SnackBar(
                  //       content: Text(
                  //         "Please enter Location and Sample Name",
                  //       ),
                  //     ),
                  //   );
                  //   return;
                  // }

                  WaterSampleRequest request = WaterSampleRequest(
                    lead: parseValue(leadController),
                    cadmium: parseValue(cadmiumController),
                    arsenic: parseValue(arsenicController),
                    mercury: parseValue(mercuryController),
                    chromium: parseValue(chromiumController),
                    nickel: parseValue(nickelController),
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProcessingScreen(
                        request: request,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Calculate",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}