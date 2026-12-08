

// //phase 1

// import 'package:flutter/material.dart';
// import 'package:heavyguard/core/constants/app_colors.dart';
// import 'package:heavyguard/models/water_sample_request.dart';
// import 'package:heavyguard/screens/processing/processing_screen.dart';
// import 'dart:typed_data';

// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';

// import 'package:heavyguard/core/constants/app_colors.dart';
// import 'package:heavyguard/models/water_sample_request.dart';
// import 'package:heavyguard/screens/processing/processing_screen.dart';
// import 'package:heavyguard/services/pdf_parser_service.dart';
// class UploadScreen extends StatefulWidget {
//   const UploadScreen({super.key});

//   @override
//   State<UploadScreen> createState() => _UploadScreenState();
// }

// class _UploadScreenState extends State<UploadScreen> {
//   // final TextEditingController locationController = TextEditingController();
//   // final TextEditingController sampleController = TextEditingController();

//   final TextEditingController leadController = TextEditingController();
//   final TextEditingController cadmiumController = TextEditingController();
//   final TextEditingController arsenicController = TextEditingController();
//   final TextEditingController mercuryController = TextEditingController();
//   final TextEditingController chromiumController = TextEditingController();
//   final TextEditingController nickelController = TextEditingController();

//   @override
//   void dispose() {
//     // locationController.dispose();
//     // sampleController.dispose();
//     leadController.dispose();
//     cadmiumController.dispose();
//     arsenicController.dispose();
//     mercuryController.dispose();
//     chromiumController.dispose();
//     nickelController.dispose();
//     super.dispose();
//   }
//   //adding a new function
//   Future<void> pickAndReadPdf() async {
//   try {
//     final result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//       withData: true,
//     );

//     if (result == null) {
//       return;
//     }

//     final Uint8List? bytes = result.files.single.bytes;

//     if (bytes == null) {
//       _showMessage("Unable to read PDF");
//       return;
//     }

//     _showMessage("Reading PDF...");

//     final values = await PdfParserService.extractHeavyMetals(bytes);

//     setState(() {
//       leadController.text = _formatValue(values['lead']);
//       cadmiumController.text = _formatValue(values['cadmium']);
//       arsenicController.text = _formatValue(values['arsenic']);
//       mercuryController.text = _formatValue(values['mercury']);
//       chromiumController.text = _formatValue(values['chromium']);
//       nickelController.text = _formatValue(values['nickel']);
//     });

//     _showMessage("PDF values extracted successfully");
//   } catch (e) {
//     _showMessage("Failed to read PDF: $e");
//   }
// }

// String _formatValue(double? value) {
//   if (value == null || value == 0) {
//     return "";
//   }

//   return value.toString();
// }

// void _showMessage(String message) {
//   if (!mounted) return;

//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(
//       content: Text(message),
//     ),
//   );
// }
// /////////this is the end of the new function

//   Widget buildTextField(
//     String label,
//     TextEditingController controller, {
//     bool isNumber = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: TextField(
//         controller: controller,
//         keyboardType: isNumber
//             ? const TextInputType.numberWithOptions(decimal: true)
//             : TextInputType.text,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }

//   double parseValue(TextEditingController controller) {
//     return double.tryParse(controller.text.trim()) ?? 0.0;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         title: const Text("Manual Entry"),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Enter Water Sample Details",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 8),

//             const Text(
//               "Fill in the heavy metal concentrations below.",
//               style: TextStyle(color: Colors.grey),
//             ),

//             const SizedBox(height: 25),

//             // buildTextField("Location", locationController),
//             // buildTextField("Sample Name", sampleController),

//             buildTextField(
//               "Lead (Pb) mg/L",
//               leadController,
//               isNumber: true,
//             ),

//             buildTextField(
//               "Cadmium (Cd) mg/L",
//               cadmiumController,
//               isNumber: true,
//             ),

//             buildTextField(
//               "Arsenic (As) mg/L",
//               arsenicController,
//               isNumber: true,
//             ),

//             buildTextField(
//               "Mercury (Hg) mg/L",
//               mercuryController,
//               isNumber: true,
//             ),

//             buildTextField(
//               "Chromium (Cr) mg/L",
//               chromiumController,
//               isNumber: true,
//             ),

//             buildTextField(
//               "Nickel (Ni) mg/L",
//               nickelController,
//               isNumber: true,
//             ),

//             const SizedBox(height: 25),

//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: () {

//                   // if (locationController.text.trim().isEmpty ||
//                   //     sampleController.text.trim().isEmpty) {
//                   //   ScaffoldMessenger.of(context).showSnackBar(
//                   //     const SnackBar(
//                   //       content: Text(
//                   //         "Please enter Location and Sample Name",
//                   //       ),
//                   //     ),
//                   //   );
//                   //   return;
//                   // }

//                   WaterSampleRequest request = WaterSampleRequest(
//                     lead: parseValue(leadController),
//                     cadmium: parseValue(cadmiumController),
//                     arsenic: parseValue(arsenicController),
//                     mercury: parseValue(mercuryController),
//                     chromium: parseValue(chromiumController),
//                     nickel: parseValue(nickelController),
//                   );

//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ProcessingScreen(
//                         request: request,
//                       ),
//                     ),
//                   );
//                 },
//                 child: const Text(
//                   "Calculate",
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:heavyguard/core/constants/app_colors.dart';
import 'package:heavyguard/models/water_sample_request.dart';
import 'package:heavyguard/screens/processing/processing_screen.dart';
import 'package:heavyguard/services/pdf_parser_service.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  // ----------------------------------------------------------
  // TEXT CONTROLLERS
  // ----------------------------------------------------------

  final TextEditingController leadController =
      TextEditingController();

  final TextEditingController cadmiumController =
      TextEditingController();

  final TextEditingController arsenicController =
      TextEditingController();

  final TextEditingController mercuryController =
      TextEditingController();

  final TextEditingController chromiumController =
      TextEditingController();

  final TextEditingController nickelController =
      TextEditingController();

  // Used while PDF is being processed
  bool isReadingPdf = false;

  // ----------------------------------------------------------
  // DISPOSE
  // ----------------------------------------------------------

  @override
  void dispose() {
    leadController.dispose();
    cadmiumController.dispose();
    arsenicController.dispose();
    mercuryController.dispose();
    chromiumController.dispose();
    nickelController.dispose();

    super.dispose();
  }

  // ----------------------------------------------------------
  // PICK AND READ PDF
  // ----------------------------------------------------------

  Future<void> pickAndReadPdf() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: true,
      );

      // User cancelled file selection
      if (result == null) {
        return;
      }

      final PlatformFile file = result.files.single;

      final Uint8List? bytes = file.bytes;

      if (bytes == null) {
        _showMessage(
          "Unable to read the selected PDF.",
        );
        return;
      }

      setState(() {
        isReadingPdf = true;
      });

      _showMessage(
        "Reading laboratory report...",
      );

      // ------------------------------------------------------
      // SEND PDF TO PDF PARSER SERVICE
      // ------------------------------------------------------

      final Map<String, double> values =
          await PdfParserService.extractHeavyMetals(
        bytes,
      );

      if (!mounted) return;

      // ------------------------------------------------------
      // FILL THE TEXT FIELDS
      // ------------------------------------------------------

      setState(() {
        leadController.text =
            _formatValue(values['lead']);

        cadmiumController.text =
            _formatValue(values['cadmium']);

        arsenicController.text =
            _formatValue(values['arsenic']);

        mercuryController.text =
            _formatValue(values['mercury']);

        chromiumController.text =
            _formatValue(values['chromium']);

        nickelController.text =
            _formatValue(values['nickel']);

        isReadingPdf = false;
      });

      // ------------------------------------------------------
      // CHECK WHETHER ANY VALUES WERE FOUND
      // ------------------------------------------------------

      final bool foundAnyValue =
          values.values.any(
        (value) => value != 0.0,
      );

      if (foundAnyValue) {
        _showMessage(
          "Values extracted successfully. Please verify them.",
        );
      } else {
        _showMessage(
          "No heavy metal values were found in the PDF.",
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isReadingPdf = false;
      });

      _showMessage(
        "Failed to read PDF: $e",
      );
    }
  }

  // ----------------------------------------------------------
  // FORMAT VALUE
  // ----------------------------------------------------------

  String _formatValue(double? value) {
    if (value == null || value == 0.0) {
      return "";
    }

    return value.toString();
  }

  // ----------------------------------------------------------
  // SHOW MESSAGE
  // ----------------------------------------------------------

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // ----------------------------------------------------------
  // TEXT FIELD
  // ----------------------------------------------------------

  Widget buildTextField(
    String label,
    TextEditingController controller, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextField(
        controller: controller,

        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(
                decimal: true,
              )
            : TextInputType.text,

        decoration: InputDecoration(
          labelText: label,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              12,
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // PARSE VALUE
  // ----------------------------------------------------------

  double parseValue(
    TextEditingController controller,
  ) {
    return double.tryParse(
          controller.text.trim(),
        ) ??
        0.0;
  }

  // ----------------------------------------------------------
  // CALCULATE
  // ----------------------------------------------------------

  void calculate() {
    final WaterSampleRequest request =
        WaterSampleRequest(
      lead: parseValue(
        leadController,
      ),

      cadmium: parseValue(
        cadmiumController,
      ),

      arsenic: parseValue(
        arsenicController,
      ),

      mercury: parseValue(
        mercuryController,
      ),

      chromium: parseValue(
        chromiumController,
      ),

      nickel: parseValue(
        nickelController,
      ),
    );

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) => ProcessingScreen(
          request: request,
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // BUILD
  // ----------------------------------------------------------

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,

      // ------------------------------------------------------
      // APP BAR
      // ------------------------------------------------------

      appBar: AppBar(
        backgroundColor:
            AppColors.background,

        elevation: 0,

        title: const Text(
          "Water Sample",
        ),
      ),

      // ------------------------------------------------------
      // BODY
      // ------------------------------------------------------

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          20,
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // ------------------------------------------------
            // TITLE
            // ------------------------------------------------

            const Text(
              "Enter Water Sample Details",

              style: TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            const Text(
              "Upload a laboratory report or "
              "enter the heavy metal "
              "concentrations manually.",

              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(
              height: 25,
            ),

            // ------------------------------------------------
            // PDF UPLOAD BUTTON
            // ------------------------------------------------

            SizedBox(
              width: double.infinity,
              height: 55,

              child:
                  OutlinedButton.icon(
                onPressed:
                    isReadingPdf
                        ? null
                        : pickAndReadPdf,

                icon: isReadingPdf
                    ? const SizedBox(
                        width: 20,
                        height: 20,

                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        Icons.picture_as_pdf,
                      ),

                label: Text(
                  isReadingPdf
                      ? "Reading PDF..."
                      : "Upload Laboratory Report PDF",

                  style:
                      const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // ------------------------------------------------
            // OR DIVIDER
            // ------------------------------------------------

            const Row(
              children: [

                Expanded(
                  child: Divider(),
                ),

                Padding(
                  padding:
                      EdgeInsets.symmetric(
                    horizontal: 12,
                  ),

                  child: Text(
                    "OR ENTER MANUALLY",

                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: Divider(),
                ),
              ],
            ),

            const SizedBox(
              height: 25,
            ),

            // ------------------------------------------------
            // LEAD
            // ------------------------------------------------

            buildTextField(
              "Lead (Pb) mg/L",
              leadController,
              isNumber: true,
            ),

            // ------------------------------------------------
            // CADMIUM
            // ------------------------------------------------

            buildTextField(
              "Cadmium (Cd) mg/L",
              cadmiumController,
              isNumber: true,
            ),

            // ------------------------------------------------
            // ARSENIC
            // ------------------------------------------------

            buildTextField(
              "Arsenic (As) mg/L",
              arsenicController,
              isNumber: true,
            ),

            // ------------------------------------------------
            // MERCURY
            // ------------------------------------------------

            buildTextField(
              "Mercury (Hg) mg/L",
              mercuryController,
              isNumber: true,
            ),

            // ------------------------------------------------
            // CHROMIUM
            // ------------------------------------------------

            buildTextField(
              "Chromium (Cr) mg/L",
              chromiumController,
              isNumber: true,
            ),

            // ------------------------------------------------
            // NICKEL
            // ------------------------------------------------

            buildTextField(
              "Nickel (Ni) mg/L",
              nickelController,
              isNumber: true,
            ),

            const SizedBox(
              height: 5,
            ),

            // ------------------------------------------------
            // VERIFICATION MESSAGE
            // ------------------------------------------------

            const Text(
              "Please verify the extracted values "
              "before calculating the pollution indices.",

              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

            const SizedBox(
              height: 25,
            ),

            // ------------------------------------------------
            // CALCULATE BUTTON
            // ------------------------------------------------

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed:
                    isReadingPdf
                        ? null
                        : calculate,

                child: const Text(
                  "Calculate",

                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}