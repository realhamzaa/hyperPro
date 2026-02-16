import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';

class ReportsDashboardScreen extends StatelessWidget {
  const ReportsDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reports)),
      body: const Center(child: Text('Reports Dashboard Screen')),
    );
  }
}
