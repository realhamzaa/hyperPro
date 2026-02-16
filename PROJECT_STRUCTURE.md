# Hyper Pro - Folder Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_sizes.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── utils/
│   │   ├── formatters.dart
│   │   ├── validators.dart
│   │   └── encryption_helper.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── liquid_glass_theme.dart
│   └── widgets/
│       ├── loading_overlay.dart
│       ├── error_widget.dart
│       ├── ios_style_dialog.dart
│       └── custom_button.dart
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── auth_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── login_usecase.dart
│   │   │       ├── logout_usecase.dart
│   │   │       └── verify_pin_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_provider.dart
│   │       ├── screens/
│   │       │   ├── login_screen.dart
│   │       │   └── splash_screen.dart
│   │       └── widgets/
│   │           └── pin_input_widget.dart
│   │
│   ├── products/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── products_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── product_model.dart
│   │   │   └── repositories/
│   │   │       └── products_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── product.dart
│   │   │   ├── repositories/
│   │   │   │   └── products_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_all_products_usecase.dart
│   │   │       ├── add_product_usecase.dart
│   │   │       ├── update_product_usecase.dart
│   │   │       └── delete_product_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── products_provider.dart
│   │       ├── screens/
│   │       │   ├── products_list_screen.dart
│   │       │   └── product_form_screen.dart
│   │       └── widgets/
│   │           ├── product_card.dart
│   │           └── product_search_delegate.dart
│   │
│   ├── pos/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── pos_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   ├── cart_item_model.dart
│   │   │   │   └── sale_model.dart
│   │   │   └── repositories/
│   │   │       └── pos_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── cart_item.dart
│   │   │   │   └── sale.dart
│   │   │   ├── repositories/
│   │   │   │   └── pos_repository.dart
│   │   │   └── usecases/
│   │   │       ├── create_sale_usecase.dart
│   │   │       ├── apply_discount_usecase.dart
│   │   │       └── scan_barcode_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   ├── pos_provider.dart
│   │       │   └── cart_provider.dart
│   │       ├── screens/
│   │       │   └── pos_screen.dart
│   │       └── widgets/
│   │           ├── cart_widget.dart
│   │           ├── product_grid.dart
│   │           ├── checkout_dialog.dart
│   │           └── barcode_scanner_widget.dart
│   │
│   ├── invoices/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── invoices_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── invoice_model.dart
│   │   │   └── repositories/
│   │   │       └── invoices_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── invoice.dart
│   │   │   ├── repositories/
│   │   │   │   └── invoices_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_invoices_usecase.dart
│   │   │       └── get_invoice_details_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── invoices_provider.dart
│   │       ├── screens/
│   │       │   ├── invoices_list_screen.dart
│   │       │   └── invoice_details_screen.dart
│   │       └── widgets/
│   │           └── invoice_card.dart
│   │
│   ├── stock/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── stock_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── stock_movement_model.dart
│   │   │   └── repositories/
│   │   │       └── stock_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── stock_movement.dart
│   │   │   ├── repositories/
│   │   │   │   └── stock_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_stock_movements_usecase.dart
│   │   │       ├── add_stock_usecase.dart
│   │   │       └── update_stock_on_sale_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── stock_provider.dart
│   │       ├── screens/
│   │       │   └── stock_screen.dart
│   │       └── widgets/
│   │           └── stock_movement_card.dart
│   │
│   ├── reports/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── reports_local_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── sales_report_model.dart
│   │   │   └── repositories/
│   │   │       └── reports_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── sales_report.dart
│   │   │   ├── repositories/
│   │   │   │   └── reports_repository.dart
│   │   │   └── usecases/
│   │   │       ├── get_daily_sales_usecase.dart
│   │   │       ├── get_monthly_sales_usecase.dart
│   │   │       └── get_top_products_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── reports_provider.dart
│   │       ├── screens/
│   │       │   ├── reports_dashboard_screen.dart
│   │       │   └── detailed_report_screen.dart
│   │       └── widgets/
│   │           ├── sales_chart.dart
│   │           └── report_card.dart
│   │
│   ├── backup/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── backup_local_datasource.dart
│   │   │   └── repositories/
│   │   │       └── backup_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── backup_repository.dart
│   │   │   └── usecases/
│   │   │       ├── export_data_usecase.dart
│   │   │       └── import_data_usecase.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── backup_provider.dart
│   │       └── screens/
│   │           └── backup_screen.dart
│   │
│   └── settings/
│       └── presentation/
│           ├── providers/
│           │   └── settings_provider.dart
│           ├── screens/
│           │   └── settings_screen.dart
│           └── widgets/
│               └── setting_item.dart
│
├── database/
│   ├── app_database.dart
│   ├── daos/
│   │   ├── products_dao.dart
│   │   ├── sales_dao.dart
│   │   ├── stock_movements_dao.dart
│   │   └── users_dao.dart
│   └── tables/
│       ├── products_table.dart
│       ├── sales_table.dart
│       ├── sale_items_table.dart
│       ├── stock_movements_table.dart
│       └── users_table.dart
│
├── routes/
│   ├── app_router.dart
│   └── route_names.dart
│
└── main.dart

assets/
└── fonts/
    ├── Cairo-Regular.ttf
    ├── Cairo-Bold.ttf
    ├── Cairo-SemiBold.ttf
    ├── Cairo-Medium.ttf
    └── Cairo-Light.ttf
```

## Key Points:

1. **Clean Architecture**: 3 layers (Data, Domain, Presentation) per feature
2. **Feature-based**: Each feature is completely isolated
3. **Database**: Separate folder for Drift tables and DAOs
4. **Code Generation**: All boilerplate handled by build_runner
5. **Type-safe Routing**: go_router with named routes
6. **State Management**: Riverpod providers per feature
