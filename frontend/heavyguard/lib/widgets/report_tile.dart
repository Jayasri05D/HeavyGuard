import 'package:flutter/material.dart';

class ReportTile extends StatelessWidget {
  final String fileName;
  final String risk;
  final String date;

  const ReportTile({
    super.key,
    required this.fileName,
    required this.risk,
    required this.date,
  });

  Color getRiskColor() {
    switch (risk.toLowerCase()) {
      case "high":
        return Colors.red;

      case "moderate":
        return Colors.orange;

      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const Icon(
          Icons.picture_as_pdf,
          color: Colors.red,
        ),
        title: Text(fileName),
        subtitle: Text(date),
        trailing: Chip(
          label: Text(risk),
          backgroundColor: getRiskColor().withOpacity(.15),
          labelStyle: TextStyle(
            color: getRiskColor(),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}