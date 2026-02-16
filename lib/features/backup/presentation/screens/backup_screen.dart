import 'package:flutter/material.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';

class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.backup)),
      body: const Center(child: Text('Backup Screen')),
    );
  }
}
