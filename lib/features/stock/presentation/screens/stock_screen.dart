import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';

class StockScreen extends StatelessWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.stock)),
      body: const Center(child: Text('Stock Screen')),
    );
  }
}
