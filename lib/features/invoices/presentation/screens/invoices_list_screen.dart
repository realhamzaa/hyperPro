import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';

class InvoicesListScreen extends StatelessWidget {
  const InvoicesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.invoices)),
      body: const Center(child: Text('Invoices List Screen')),
    );
  }
}
