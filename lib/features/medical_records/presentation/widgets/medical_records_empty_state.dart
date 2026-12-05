import 'package:flutter/material.dart';

class MedicalRecordsEmptyState extends StatelessWidget {
  final String message;

  const MedicalRecordsEmptyState({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15),
      ),
    );
  }
}
