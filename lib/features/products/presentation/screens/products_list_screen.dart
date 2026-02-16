import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';

class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.products)),
      body: const Center(child: Text('Products List Screen')),
    );
  }
}
