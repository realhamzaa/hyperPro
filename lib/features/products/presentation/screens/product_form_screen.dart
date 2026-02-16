import 'package:flutter/material.dart';

class ProductFormScreen extends StatelessWidget {
  final int? productId;
  const ProductFormScreen({super.key, this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Form')),
      body: const Center(child: Text('Product Form Screen')),
    );
  }
}
