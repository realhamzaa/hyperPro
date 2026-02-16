#!/bin/bash

# Create placeholder screens for remaining features

# Products
mkdir -p lib/features/products/presentation/screens
cat > lib/features/products/presentation/screens/products_list_screen.dart << 'DART'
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
DART

cat > lib/features/products/presentation/screens/product_form_screen.dart << 'DART'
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
DART

# Invoices
mkdir -p lib/features/invoices/presentation/screens
cat > lib/features/invoices/presentation/screens/invoices_list_screen.dart << 'DART'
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
DART

cat > lib/features/invoices/presentation/screens/invoice_details_screen.dart << 'DART'
import 'package:flutter/material.dart';

class InvoiceDetailsScreen extends StatelessWidget {
  final int invoiceId;
  const InvoiceDetailsScreen({super.key, required this.invoiceId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invoice Details')),
      body: Center(child: Text('Invoice #$invoiceId Details')),
    );
  }
}
DART

# Stock
mkdir -p lib/features/stock/presentation/screens
cat > lib/features/stock/presentation/screens/stock_screen.dart << 'DART'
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
DART

# Reports
mkdir -p lib/features/reports/presentation/screens
cat > lib/features/reports/presentation/screens/reports_dashboard_screen.dart << 'DART'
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
DART

# Settings
mkdir -p lib/features/settings/presentation/screens
cat > lib/features/settings/presentation/screens/settings_screen.dart << 'DART'
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hyper_pro/core/constants/app_colors.dart';
import 'package:hyper_pro/core/constants/app_strings.dart';
import 'package:hyper_pro/core/constants/app_sizes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: ListView(
          padding: EdgeInsets.all(AppSizes.space16.w),
          children: [
            SizedBox(height: AppSizes.space16.h),
            Center(
              child: Text(
                AppStrings.developedBy,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
DART

# Backup
mkdir -p lib/features/backup/presentation/screens
cat > lib/features/backup/presentation/screens/backup_screen.dart << 'DART'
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
DART

echo "Placeholder screens created successfully!"
