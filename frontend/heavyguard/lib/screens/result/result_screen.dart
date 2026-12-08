

//phase 2 *******************************************
// import 'package:flutter/material.dart';
// import 'package:heavyguard/models/index_response.dart';
// import '../../routes/app_routes.dart';

// class ResultScreen extends StatelessWidget {
//   final IndexResponse response;

//   const ResultScreen({
//     super.key,
//     required this.response,
//   });

//   Widget buildCard(
//     String title,
//     String value,
//     Color color,
//     IconData icon,
//   ) {
//     return Card(
//       elevation: 2,
//       child: SizedBox(
//         width: 160,
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               Icon(
//                 icon,
//                 color: color,
//                 size: 32,
//               ),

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

//   Widget buildStatusCard(
//     String title,
//     String value,
//     Color color,
//     IconData icon,
//   ) {
//     return Card(
//       child: ListTile(
//         leading: Icon(
//           icon,
//           color: color,
//         ),
//         title: Text(title),
//         trailing: Text(
//           value,
//           style: TextStyle(
//             color: color,
//             fontWeight: FontWeight.bold,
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
//               alignment: WrapAlignment.center,
//               children: [

//                 buildCard(
//                   "HMPI",
//                   response.hmpi.toStringAsFixed(2),
//                   Colors.red,
//                   Icons.warning,
//                 ),

//                 buildCard(
//                   "HPI",
//                   response.hpi.toStringAsFixed(2),
//                   Colors.orange,
//                   Icons.analytics,
//                 ),

//                 buildCard(
//                   "HEI",
//                   response.hei.toStringAsFixed(2),
//                   Colors.green,
//                   Icons.water_drop,
//                 ),

//                 buildCard(
//                   "WQI",
//                   response.wqi.toStringAsFixed(2),
//                   Colors.blue,
//                   Icons.calculate,
//                 ),

//               ],
//             ),

//             const SizedBox(height: 25),

//             buildStatusCard(
//               "Water Quality",
//               response.waterQuality,
//               Colors.green,
//               Icons.water,
//             ),

//             buildStatusCard(
//               "Risk Level",
//               response.riskLevel,
//               Colors.red,
//               Icons.warning,
//             ),

//             const SizedBox(height: 40),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.pushReplacementNamed(
//                     context,
//                     AppRoutes.home,
//                   );
//                 },
//                 icon: const Icon(Icons.home),
//                 label: const Text("Back to Dashboard"),
//               ),
//             ),

//             const SizedBox(height: 15),

//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 onPressed: () {
//                   Navigator.pushNamed(
//                     context,
//                     AppRoutes.reports,
//                   );
//                 },
//                 icon: const Icon(Icons.description),
//                 label: const Text("View Reports"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//***************************************************** */


// import 'package:flutter/material.dart';
// import 'package:heavyguard/models/index_response.dart';
// import '../../routes/app_routes.dart';

// class ResultScreen extends StatelessWidget {
//   final IndexResponse response;

//   const ResultScreen({
//     super.key,
//     required this.response,
//   });

//   // ==========================================================
//   // INDEX CARD
//   // ==========================================================

//   Widget buildIndexCard(
//     String title,
//     String value,
//     Color color,
//     IconData icon,
//   ) {
//     return Card(
//       elevation: 2,
//       child: SizedBox(
//         width: 160,
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               Icon(
//                 icon,
//                 color: color,
//                 size: 32,
//               ),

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

//   // ==========================================================
//   // STATUS CARD
//   // ==========================================================

//   Widget buildStatusCard(
//     String title,
//     String value,
//     Color color,
//     IconData icon,
//   ) {
//     return Card(
//       child: ListTile(
//         leading: Icon(
//           icon,
//           color: color,
//         ),
//         title: Text(title),
//         trailing: Text(
//           value,
//           style: TextStyle(
//             color: color,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }

//   // ==========================================================
//   // METAL CARD
//   // ==========================================================

//   Widget buildMetalCard(
//     MetalResult metal,
//   ) {
//     final Color statusColor =
//         metal.exceeded
//             ? Colors.red
//             : Colors.green;

//     final IconData statusIcon =
//         metal.exceeded
//             ? Icons.warning
//             : Icons.check_circle;

//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment:
//               CrossAxisAlignment.start,
//           children: [

//             // --------------------------------------------------
//             // METAL NAME
//             // --------------------------------------------------

//             Row(
//               children: [

//                 Icon(
//                   statusIcon,
//                   color: statusColor,
//                 ),

//                 const SizedBox(width: 10),

//                 Expanded(
//                   child: Text(
//                     "${metal.metal} (${metal.symbol})",
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),

//                 Text(
//                   metal.exceeded
//                       ? "EXCEEDED"
//                       : "SAFE",
//                   style: TextStyle(
//                     color: statusColor,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 15),

//             // --------------------------------------------------
//             // MEASURED VALUE
//             // --------------------------------------------------

//             Row(
//               mainAxisAlignment:
//                   MainAxisAlignment.spaceBetween,
//               children: [

//                 const Text(
//                   "Measured",
//                   style: TextStyle(
//                     color: Colors.grey,
//                   ),
//                 ),

//                 Text(
//                   "${metal.measuredValue} ${metal.unit}",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // --------------------------------------------------
//             // LIMIT
//             // --------------------------------------------------

//             Row(
//               mainAxisAlignment:
//                   MainAxisAlignment.spaceBetween,
//               children: [

//                 const Text(
//                   "Permissible limit",
//                   style: TextStyle(
//                     color: Colors.grey,
//                   ),
//                 ),

//                 Text(
//                   "${metal.permissibleLimit} ${metal.unit}",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // --------------------------------------------------
//             // EXCEEDANCE
//             // --------------------------------------------------

//             if (metal.exceeded)
//               Row(
//                 mainAxisAlignment:
//                     MainAxisAlignment.spaceBetween,
//                 children: [

//                   const Text(
//                     "Exceedance",
//                     style: TextStyle(
//                       color: Colors.grey,
//                     ),
//                   ),

//                   Text(
//                     "${metal.exceedanceRatio.toStringAsFixed(2)} × limit",
//                     style: const TextStyle(
//                       color: Colors.red,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ==========================================================
//   // RECOMMENDATION CARD
//   // ==========================================================

//   Widget buildRecommendation(
//     String recommendation,
//     int index,
//   ) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 10),
//       child: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Row(
//           crossAxisAlignment:
//               CrossAxisAlignment.start,
//           children: [

//             CircleAvatar(
//               radius: 15,
//               child: Text(
//                 "${index + 1}",
//                 style: const TextStyle(
//                   fontSize: 13,
//                 ),
//               ),
//             ),

//             const SizedBox(width: 12),

//             Expanded(
//               child: Text(
//                 recommendation,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   height: 1.4,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ==========================================================
//   // SECTION TITLE
//   // ==========================================================

//   Widget buildSectionTitle(
//     String title,
//     IconData icon,
//   ) {
//     return Row(
//       children: [

//         Icon(
//           icon,
//           size: 24,
//         ),

//         const SizedBox(width: 8),

//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 21,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     );
//   }

//   // ==========================================================
//   // MAIN BUILD
//   // ==========================================================

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(

//       appBar: AppBar(
//         title: const Text(
//           "Analysis Result",
//         ),
//       ),

//       body: SingleChildScrollView(

//         padding: const EdgeInsets.all(16),

//         child: Column(
//           crossAxisAlignment:
//               CrossAxisAlignment.start,

//           children: [

//             // ==================================================
//             // OVERVIEW
//             // ==================================================

//             const Text(
//               "Water Quality Overview",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 8),

//             Text(
//               "Standard: ${response.selectedStandard}",
//               style: const TextStyle(
//                 color: Colors.grey,
//               ),
//             ),

//             const SizedBox(height: 20),

//             // ==================================================
//             // INDEX CARDS
//             // ==================================================

//             Center(
//               child: Wrap(
//                 spacing: 10,
//                 runSpacing: 10,
//                 alignment:
//                     WrapAlignment.center,
//                 children: [

//                   buildIndexCard(
//                     "HPI",
//                     response.hpi
//                         .toStringAsFixed(2),
//                     Colors.orange,
//                     Icons.analytics,
//                   ),

//                   buildIndexCard(
//                     "HMPI",
//                     response.hmpi
//                         .toStringAsFixed(2),
//                     Colors.red,
//                     Icons.warning,
//                   ),

//                   buildIndexCard(
//                     "HEI",
//                     response.hei
//                         .toStringAsFixed(2),
//                     Colors.green,
//                     Icons.water_drop,
//                   ),

//                   buildIndexCard(
//                     "WQI",
//                     response.wqi
//                         .toStringAsFixed(2),
//                     Colors.blue,
//                     Icons.calculate,
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 25),

//             // ==================================================
//             // WATER QUALITY
//             // ==================================================

//             buildStatusCard(
//               "Water Quality",
//               response.waterQuality,
//               Colors.blue,
//               Icons.water,
//             ),

//             buildStatusCard(
//               "Risk Level",
//               response.riskLevel,
//               response.riskLevel
//                           .toLowerCase() ==
//                       "low"
//                   ? Colors.green
//                   : Colors.red,
//               Icons.warning,
//             ),

//             const SizedBox(height: 30),

//             // ==================================================
//             // METAL ANALYSIS
//             // ==================================================

//             buildSectionTitle(
//               "Heavy Metal Analysis",
//               Icons.science,
//             ),

//             const SizedBox(height: 15),

//             if (response.metalResults.isEmpty)
//               const Card(
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Text(
//                     "No metal analysis data available.",
//                   ),
//                 ),
//               ),

//             ...response.metalResults.map(
//               (metal) =>
//                   buildMetalCard(metal),
//             ),

//             const SizedBox(height: 25),

//             // ==================================================
//             // RECOMMENDATIONS
//             // ==================================================

//             buildSectionTitle(
//               "Recommended Actions",
//               Icons.health_and_safety,
//             ),

//             const SizedBox(height: 15),

//             if (response.recommendations.isEmpty)
//               const Card(
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Text(
//                     "No recommendations available.",
//                   ),
//                 ),
//               ),

//             ...response.recommendations
//                 .asMap()
//                 .entries
//                 .map(
//                   (entry) =>
//                       buildRecommendation(
//                     entry.value,
//                     entry.key,
//                   ),
//                 ),

//             const SizedBox(height: 30),

//             // ==================================================
//             // DASHBOARD
//             // ==================================================

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {

//                   Navigator.pushReplacementNamed(
//                     context,
//                     AppRoutes.home,
//                   );
//                 },

//                 icon: const Icon(
//                   Icons.home,
//                 ),

//                 label: const Text(
//                   "Back to Dashboard",
//                 ),
//               ),
//             ),

//             const SizedBox(height: 15),

//             // ==================================================
//             // REPORT
//             // ==================================================

//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 onPressed: () {

//                   Navigator.pushNamed(
//                     context,
//                     AppRoutes.reports,
//                   );
//                 },

//                 icon: const Icon(
//                   Icons.description,
//                 ),

//                 label: const Text(
//                   "View Reports",
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'dart:html' as html;
import 'package:heavyguard/models/index_response.dart';
import 'package:heavyguard/models/water_sample_request.dart';
import 'package:heavyguard/services/report_service.dart';

import '../../routes/app_routes.dart';

class ResultScreen extends StatelessWidget {
  final IndexResponse response;
  final WaterSampleRequest request;

  const ResultScreen({
    super.key,
    required this.response,
    required this.request,
  });

  // ==========================================================
  // INDEX CARD
  // ==========================================================

  Widget buildIndexCard(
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

  // ==========================================================
  // STATUS CARD
  // ==========================================================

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

  // ==========================================================
  // METAL CARD
  // ==========================================================

  Widget buildMetalCard(
    MetalResult metal,
  ) {
    final Color statusColor =
        metal.exceeded
            ? Colors.red
            : Colors.green;

    final IconData statusIcon =
        metal.exceeded
            ? Icons.warning
            : Icons.check_circle;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // --------------------------------------------------
            // METAL NAME
            // --------------------------------------------------

            Row(
              children: [
                Icon(
                  statusIcon,
                  color: statusColor,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    "${metal.metal} (${metal.symbol})",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Text(
                  metal.exceeded
                      ? "EXCEEDED"
                      : "SAFE",
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // --------------------------------------------------
            // MEASURED VALUE
            // --------------------------------------------------

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Measured",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

                Text(
                  "${metal.measuredValue} ${metal.unit}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // --------------------------------------------------
            // LIMIT
            // --------------------------------------------------

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Permissible limit",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

                Text(
                  "${metal.permissibleLimit} ${metal.unit}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // --------------------------------------------------
            // EXCEEDANCE
            // --------------------------------------------------

            if (metal.exceeded)
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Exceedance",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  Text(
                    "${metal.exceedanceRatio.toStringAsFixed(2)} × limit",
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // RECOMMENDATION CARD
  // ==========================================================

  Widget buildRecommendation(
    String recommendation,
    int index,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 15,
              child: Text(
                "${index + 1}",
                style: const TextStyle(
                  fontSize: 13,
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                recommendation,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SECTION TITLE
  // ==========================================================

  Widget buildSectionTitle(
    String title,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 24,
        ),

        const SizedBox(width: 8),

        Text(
          title,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // DOWNLOAD PDF
  // ==========================================================

  Future<void> downloadPdf(
    BuildContext context,
  ) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Generating PDF report...",
          ),
        ),
      );

      final pdfBytes =
          await ReportService.generatePdf(
        request,
      );

      final blob = html.Blob(
        [pdfBytes],
        'application/pdf',
      );

      final url =
          html.Url.createObjectUrlFromBlob(blob);

      final anchor =
          html.AnchorElement(
            href: url,
          )
            ..setAttribute(
              'download',
              'HeavyGuard_Water_Quality_Report.pdf',
            )
            ..click();

      html.Url.revokeObjectUrl(url);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "PDF report downloaded successfully.",
          ),
        ),
      );

    } catch (e) {

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Failed to generate PDF: $e",
          ),
        ),
      );
    }
  }

  // ==========================================================
  // MAIN BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Analysis Result",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // ==================================================
            // OVERVIEW
            // ==================================================

            const Text(
              "Water Quality Overview",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Standard: ${response.selectedStandard}",
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // ==================================================
            // INDEX CARDS
            // ==================================================

            Center(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment:
                    WrapAlignment.center,

                children: [

                  buildIndexCard(
                    "HPI",
                    response.hpi
                        .toStringAsFixed(2),
                    Colors.orange,
                    Icons.analytics,
                  ),

                  buildIndexCard(
                    "HMPI",
                    response.hmpi
                        .toStringAsFixed(2),
                    Colors.red,
                    Icons.warning,
                  ),

                  buildIndexCard(
                    "HEI",
                    response.hei
                        .toStringAsFixed(2),
                    Colors.green,
                    Icons.water_drop,
                  ),

                  buildIndexCard(
                    "WQI",
                    response.wqi
                        .toStringAsFixed(2),
                    Colors.blue,
                    Icons.calculate,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ==================================================
            // WATER QUALITY
            // ==================================================

            buildStatusCard(
              "Water Quality",
              response.waterQuality,
              Colors.blue,
              Icons.water,
            ),

            buildStatusCard(
              "Risk Level",
              response.riskLevel,
              response.riskLevel
                          .toLowerCase() ==
                      "low"
                  ? Colors.green
                  : Colors.red,
              Icons.warning,
            ),

            const SizedBox(height: 30),

            // ==================================================
            // METAL ANALYSIS
            // ==================================================

            buildSectionTitle(
              "Heavy Metal Analysis",
              Icons.science,
            ),

            const SizedBox(height: 15),

            if (response.metalResults.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "No metal analysis data available.",
                  ),
                ),
              ),

            ...response.metalResults.map(
              (metal) =>
                  buildMetalCard(metal),
            ),

            const SizedBox(height: 25),

            // ==================================================
            // RECOMMENDATIONS
            // ==================================================

            buildSectionTitle(
              "Recommended Actions",
              Icons.health_and_safety,
            ),

            const SizedBox(height: 15),

            if (response.recommendations.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "No recommendations available.",
                  ),
                ),
              ),

            ...response.recommendations
                .asMap()
                .entries
                .map(
                  (entry) =>
                      buildRecommendation(
                    entry.value,
                    entry.key,
                  ),
                ),

            const SizedBox(height: 30),

            // ==================================================
            // DASHBOARD
            // ==================================================

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.home,
                  );
                },

                icon: const Icon(
                  Icons.home,
                ),

                label: const Text(
                  "Back to Dashboard",
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ==================================================
            // DOWNLOAD PDF
            // ==================================================

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: () {
                  downloadPdf(context);
                },

                icon: const Icon(
                  Icons.picture_as_pdf,
                ),

                label: const Text(
                  "Download PDF Report",
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
