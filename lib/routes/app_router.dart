import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hyper_pro/routes/route_names.dart';
import 'package:hyper_pro/features/auth/presentation/screens/splash_screen.dart';
import 'package:hyper_pro/features/auth/presentation/screens/login_screen.dart';
import 'package:hyper_pro/features/pos/presentation/screens/pos_screen.dart';
import 'package:hyper_pro/features/products/presentation/screens/products_list_screen.dart';
import 'package:hyper_pro/features/products/presentation/screens/product_form_screen.dart';
import 'package:hyper_pro/features/invoices/presentation/screens/invoices_list_screen.dart';
import 'package:hyper_pro/features/invoices/presentation/screens/invoice_details_screen.dart';
import 'package:hyper_pro/features/stock/presentation/screens/stock_screen.dart';
import 'package:hyper_pro/features/reports/presentation/screens/reports_dashboard_screen.dart';
import 'package:hyper_pro/features/settings/presentation/screens/settings_screen.dart';
import 'package:hyper_pro/features/backup/presentation/screens/backup_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  debugLogDiagnostics: true,
  routes: [
    // Auth Routes
    GoRoute(
      path: RouteNames.splash,
      name: 'splash',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),
    GoRoute(
      path: RouteNames.login,
      name: 'login',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),

    // POS Route
    GoRoute(
      path: RouteNames.pos,
      name: 'pos',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const POSScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),

    // Products Routes
    GoRoute(
      path: RouteNames.products,
      name: 'products',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const ProductsListScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
      routes: [
        GoRoute(
          path: 'form',
          name: 'product-form',
          pageBuilder: (context, state) {
            final productId = state.uri.queryParameters['id'];
            return CustomTransitionPage(
              key: state.pageKey,
              child: ProductFormScreen(
                productId: productId != null ? int.tryParse(productId) : null,
              ),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                );
              },
            );
          },
        ),
      ],
    ),

    // Invoices Routes
    GoRoute(
      path: RouteNames.invoices,
      name: 'invoices',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const InvoicesListScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
      routes: [
        GoRoute(
          path: ':id',
          name: 'invoice-details',
          pageBuilder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            return CustomTransitionPage(
              key: state.pageKey,
              child: InvoiceDetailsScreen(invoiceId: id),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                );
              },
            );
          },
        ),
      ],
    ),

    // Stock Route
    GoRoute(
      path: RouteNames.stock,
      name: 'stock',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const StockScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),

    // Reports Route
    GoRoute(
      path: RouteNames.reports,
      name: 'reports',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const ReportsDashboardScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),

    // Settings Route
    GoRoute(
      path: RouteNames.settings,
      name: 'settings',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SettingsScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    ),

    // Backup Route
    GoRoute(
      path: RouteNames.backup,
      name: 'backup',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const BackupScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
      ),
    ),
  ],
);
