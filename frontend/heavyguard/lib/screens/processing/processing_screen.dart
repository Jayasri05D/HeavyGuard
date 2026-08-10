// import 'dart:async';

// import 'package:flutter/material.dart';

// import '../../core/constants/app_colors.dart';
// import '../../routes/app_routes.dart';

// class ProcessingScreen extends StatefulWidget {
//   const ProcessingScreen({super.key});

//   @override
//   State<ProcessingScreen> createState() => _ProcessingScreenState();
// }

// class _ProcessingScreenState extends State<ProcessingScreen> {
//   @override
//   void initState() {
//     super.initState();

//     Timer(
//       const Duration(seconds: 3),
//       () {
//         if (mounted) {
//           Navigator.pushReplacementNamed(
//             context,
//             AppRoutes.parameters,
//           );
//         }
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CircularProgressIndicator(),

//               const SizedBox(height: 40),

//               const Text(
//                 "Processing Report...",
//                 style: TextStyle(
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 30),

//               const ListTile(
//                 leading: Icon(Icons.document_scanner),
//                 title: Text("Running OCR"),
//               ),

//               const ListTile(
//                 leading: Icon(Icons.psychology),
//                 title: Text("Running NER"),
//               ),

//               const ListTile(
//                 leading: Icon(Icons.straighten),
//                 title: Text("Normalizing Units"),
//               ),

//               const ListTile(
//                 leading: Icon(Icons.analytics),
//                 title: Text("Computing Indices"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:heavyguard/api/api_service.dart';
import 'package:heavyguard/core/constants/app_colors.dart';
import 'package:heavyguard/models/index_response.dart';
import 'package:heavyguard/models/water_sample_request.dart';
import 'package:heavyguard/screens/result/parameter_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final WaterSampleRequest request;

  const ProcessingScreen({
    super.key,
    required this.request,
  });

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _processSample();
  }

  Future<void> _processSample() async {
    try {
      IndexResponse response =
          await apiService.calculateIndices(widget.request);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ParameterScreen(
            request: widget.request,
            response: response,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );

      Navigator.pop(context);
    }
  }

  Widget processingStep(IconData icon, String text) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.primary.withOpacity(0.1),
        child: Icon(
          icon,
          color: AppColors.primary,
        ),
      ),
      title: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),

              const SizedBox(height: 35),

              const Text(
                "Analyzing Water Sample...",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Please wait while HeavyGuard processes your sample.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 40),

              processingStep(
                Icons.checklist,
                "Validating Input Values",
              ),

              processingStep(
                Icons.science,
                "Analyzing Heavy Metal Concentrations",
              ),

              processingStep(
                Icons.calculate,
                "Calculating Heavy Metal Pollution Index",
              ),

              processingStep(
                Icons.verified,
                "Generating Water Quality Report",
              ),
            ],
          ),
        ),
      ),
    );
  }
}