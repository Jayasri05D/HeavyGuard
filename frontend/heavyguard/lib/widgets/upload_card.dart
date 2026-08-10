import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class UploadCard extends StatelessWidget {
  final VoidCallback onTap;

  const UploadCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // const Icon(
            //   Icons.picture_as_pdf,
            //   color: AppColors.primary,
            //   size: 55,
            // ),

            const SizedBox(height: 15),

            const Text(
              "Enter Heavy Metal Values",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Manually enter the concentration of heavy metals",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: onTap,
                icon: const Icon(Icons.upload_file),
                label: const Text("Enter Values"),
              ),
            )
          ],
        ),
      ),
    );
  }
}