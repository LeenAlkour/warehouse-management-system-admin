import 'package:admin/features/settings/orders_settings/bloc/show_orders_settings/orders_settings_bloc.dart';
import 'package:admin/nav_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'shared_preferences_fun.dart';
import 'core/strings/colors.dart';
import 'design/status/complete_status_bloc.dart';
import 'features/Validity/expired_bloc/expired_bloc.dart';
import 'features/Validity/expired_soon_bloc/expired_soon_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/register_for_warehouse_keeper_bloc/auth_bloc.dart';
import 'features/chart/by_payment_type/bloc/payment_bloc.dart';
import 'features/chart/offers_impact/offers_impact_bloc/offers_impact_bloc.dart';
import 'features/chart/sales/bloc/sales_bloc.dart';
import 'features/chart/top_moving_report/bloc/top_moving_report_bloc.dart';
import 'features/group/presentation/bloc/category_bloc.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_bloc.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_event.dart';
import 'features/report/accountsReceivable/bloc/customer_bloc.dart' show CustomerBloc;
import 'features/report/by_product/by_product.dart';
import 'features/report/customer_statment/bloc.dart';
import 'features/report/invetory/inventory.dart';
import 'features/report/net_profit_per_item/net_profit_per_item.dart';
import 'features/report/net_profit_per_offer/net_profit_per_offer.dart';
import 'features/requests/presentation/bloc/all_request_installments/all_request_reg_bloc.dart';
import 'features/unit/add_item_unit_bloc/add_item_unit_bloc.dart';
import 'features/unit/show_item_units_bloc/show_item_units_bloc.dart';
import 'injection_container.dart' as di;
import 'features/inventory/bloc/details_report_bloc/stocktake_bloc.dart';
import 'features/inventory/bloc/list_reports_bloc/inventory_report_bloc.dart';
import 'features/item/presentation/bloc/base_unit/unit_bloc.dart';
import 'features/item/presentation/bloc/category_bloc/cat_block.dart' hide CategoryBloc;
import 'features/item/presentation/bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_bloc.dart';
import 'features/item/presentation/bloc/item_bloc/show_item_bloc/items_bloc.dart';
import 'features/item/presentation/bloc/item_bloc/show_one_item/one_item_bloc.dart';
import 'features/notifications/presentation/bloc/notification_bloc.dart';
import 'features/offers/bloc/offers_bloc.dart';
import 'features/purchase/presentation/bloc/completed/completed_orders_bloc.dart';
import 'features/purchase/presentation/bloc/downloadInvoice/download_invoice_bloc.dart';
import 'features/purchase/presentation/bloc/invoice/invoice_bloc.dart';
import 'features/purchase/presentation/bloc/pending/pending_orders_bloc.dart';
import 'features/report/sales/deliveryStatus/bloc/order_bloc.dart';
import 'features/requests/presentation/bloc/all_request_reg/all_request_reg_bloc.dart';
import 'features/settings/installments_settings/bloc/installments_settings_bloc.dart';
import 'features/settings/points_settings/bloc/show_points_settings/point_settings_bloc.dart';
import 'features/suppliers/presentation/bloc/items_supplier/items_supplier_bloc.dart';
import 'features/suppliers/presentation/bloc/purchase_order/purchase_order_bloc.dart';
import 'features/suppliers/presentation/bloc/supplier/supplier_bloc.dart';
import 'firebase_options.dart';
import 'features/auth/presentation/pages/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessaging.instance.requestPermission();
  final notificationBloc = CounterNotificationBloc();
  String? token = await FirebaseMessaging.instance.getToken();
  print('FCM Token: $token');
  await TokenStorage().init();
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('📩 رسالة واردة: ${message.notification?.title}');
    notificationBloc.add(IncrementNotification());

  });

  await di.init();
  runApp(Directionality(textDirection: TextDirection.rtl, child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<ItemsSupplierBloc>()),
        BlocProvider(create: (context) => di.sl<CreatePurchaseOrderBloc>()),
        BlocProvider(create: (context) => di.sl<StockMovementBloc>()),
        BlocProvider(create: (context) => di.sl<CategoryTreeBloc>()),
        BlocProvider(create: (context) => di.sl<ProductReportsBloc>()),
        BlocProvider(create: (context) => di.sl<SalesReportsBloc>()),
        BlocProvider(create: (context) => di.sl<UnitsBloc>()),
        BlocProvider(create: (context) => di.sl<CustomerBloc>()),
        BlocProvider(create: (context) => di.sl<OfferReportsBloc>()),
        BlocProvider(create: (context) => di.sl<CustomerBloc>()),
        BlocProvider(create: (context) => di.sl<OrderBloc>()),
        BlocProvider(create: (context) => di.sl<CustomerOrdersBloc>()),
        BlocProvider(create: (context) => di.sl<OffersImpactBloc>()),
        BlocProvider(create: (context) => di.sl<WarehouseBloc>()),
        BlocProvider(create: (context) => di.sl<AddUnitBloc>()),
        BlocProvider(create: (context) => di.sl<CounterNotificationBloc>()),
        BlocProvider(create: (context) => di.sl<AuthBlocForWarehouseKeeper>()),
        BlocProvider(create: (context) => di.sl<StatusBloc>()),
        BlocProvider(create: (context) => di.sl<ExpiredBloc>()),
        BlocProvider(create: (context) => di.sl<ExpiredSoonBloc>()),
        BlocProvider(create: (context) => di.sl<StocktakeBloc>()),
        BlocProvider(create: (context) => di.sl<RequestBloc>()),
        BlocProvider(create: (context) => di.sl<OffersBloc>()),
        BlocProvider(create: (context) => di.sl<CategoryTreeBloc>()),
        BlocProvider(create: (context) => di.sl<InventoryReportBloc>()),
        BlocProvider(create: (context) => di.sl<UnitBaseBloc>()),
        BlocProvider(create: (context) => di.sl<SupplierBloc>()),
        BlocProvider(create: (context) => di.sl<DownloadFileReportBloc>()),
        BlocProvider(create: (context) => di.sl<AddDeleteUpdateItemBloc>()),
        BlocProvider(create: (context) => di.sl<ItemBloc>()),
        BlocProvider(create: (context) => di.sl<SalesBloc>()),
        BlocProvider(create: (context) => di.sl<OneItemBloc>()),
        BlocProvider(create: (context) => di.sl<PendingOrdersBloc>()),
        BlocProvider(create: (context) => di.sl<InstallmentsRequestBloc>()),
        BlocProvider(create: (context) => di.sl<CompletedOrdersBloc>()),
        BlocProvider(create: (context) => di.sl<NotificationBloc>()),
        BlocProvider(create: (context) => di.sl<InvoiceBloc>()),
        BlocProvider(create: (context) => di.sl<AuthBloc>()),
        BlocProvider(create: (context) => di.sl<PaymentBloc>()),
        BlocProvider(create: (context) => di.sl<PointSettingsBloc>()),
        BlocProvider(create: (context) => di.sl<OrdersSettingsBloc>()),
        BlocProvider(create: (context) => di.sl<InstallmentsSettingsBloc>()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.transparent,
          dividerColor: borderColor,
          dividerTheme: DividerThemeData(color: borderColor),
          colorScheme: myColorScheme,
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
            titleTextStyle: TextStyle(color: Colors.black, fontSize: 20),
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: colorApp,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: colorApp,
              foregroundColor: Colors.white,
            ),
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: colorApp),
          ),
          inputDecorationTheme: InputDecorationTheme(
            labelStyle: TextStyle(color: colorApp),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: colorApp),
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,

        home: TokenStorage().hasToken ? NavBar() : LoginScreen(),
      ),
    );
  }
}
