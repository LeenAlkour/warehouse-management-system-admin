import 'package:admin/features/group/presentation/bloc/category_bloc.dart';
import 'package:http/http.dart' as http;

import 'features/auth/customer/bloc/ blocs/customer_bloc.dart';
import 'features/chart/by_payment_type/bloc/payment_bloc.dart';
import 'features/chart/offers_impact/offers_impact_bloc/offers_impact_bloc.dart';
import 'features/chart/sales/bloc/sales_bloc.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_bloc.dart';
import 'features/report/accountsReceivable/bloc/customer_bloc.dart';
import 'features/report/by_product/by_product.dart';
import 'features/report/customer_statment/bloc.dart';
import 'features/report/invetory/inventory.dart';
import 'features/report/net_profit_per_item/net_profit_per_item.dart';
import 'features/report/net_profit_per_offer/net_profit_per_offer.dart';
import 'features/requests/domain/usecases/show_all_installments_requet_usecase.dart';
import 'features/requests/domain/usecases/update_request_installments_status_use_case.dart';
import 'features/requests/presentation/bloc/all_request_installments/all_request_reg_bloc.dart';
import 'features/unit/add_item_unit_bloc/add_item_unit_bloc.dart';
import 'features/unit/show_item_units_bloc/show_item_units_bloc.dart';
import 'imports.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => Connectivity());

  // Bloc
  sl.registerFactory(() => InvoiceBloc(httpClient: sl()));
  sl.registerFactory(() => StockMovementBloc());
  sl.registerFactory(() => ProductReportsBloc());
  sl.registerFactory(() => OfferReportsBloc());
  sl.registerFactory(() => CustomerOrdersBloc());
  sl.registerFactory(() => OffersImpactBloc());
  sl.registerFactory(() => SalesBloc());
  sl.registerFactory(() => PaymentBloc());
  sl.registerFactory(() => CustomerBloc(httpClient: sl()));
  sl.registerFactory(() => SalesReportsBloc());
  sl.registerFactory(() => OrderBloc(httpClient: sl()));
  sl.registerFactory(() => CounterNotificationBloc());
  sl.registerFactory(() => WarehouseBloc(httpClient: sl()));
  sl.registerFactory(() => OffersBloc(httpClient: sl()));
  sl.registerFactory(() => AddUnitBloc(httpClient: sl()));
  sl.registerFactory(() => ExpiredSoonBloc(httpClient: sl()));
  sl.registerFactory(() => ExpiredBloc(httpClient: sl()));
  sl.registerFactory(() => UnitsBloc(httpClient: sl()));
  sl.registerFactory(() => StatusBloc(httpClient: sl()));
  sl.registerFactory(() => StocktakeBloc(httpClient: sl()));
  sl.registerFactory(() => DownloadFileReportBloc(httpClient: sl()));
  sl.registerFactory(() => InventoryReportBloc(httpClient: sl()));

  sl.registerFactory(() => AuthBloc(loginUseCase: sl(), logoutUseCase: sl()));
  sl.registerFactory(
    () => AuthBlocForWarehouseKeeper(registerForWarehouseKeeper: sl()),
  );
  sl.registerFactory(() => UnitBaseBloc());
  sl.registerFactory(() => CategoryBloc());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerFactory(
    () => NotificationBloc(
      getNotifications: sl(),
      markNotificationAsRead: sl(),
      sendFcmToken: sl(),
    ),
  );
  sl.registerFactory(
    () => CategoryTreeBloc(addSubCategoryOrCategory: sl(), fetchCategory: sl()),
  );
  sl.registerFactory(() => CompletedOrdersBloc(getCompletedOrders: sl()));
  sl.registerFactory(() => PendingOrdersBloc(getPendingOrders: sl()));
  sl.registerFactory(
    () => SupplierBloc(
      addSupplier: sl(),
      getSuppliers: sl(),
      deleteSupplierUsecase: sl(),
    ),
  );
  sl.registerFactory(() => CreatePurchaseOrderBloc());
  sl.registerFactory(
    () =>
        AddDeleteUpdateItemBloc(addItemUseCase: sl(), deleteItemUsecase: sl()),
  );
  sl.registerFactory(() => ItemBloc(getAllItemsUseCase: sl()));
  sl.registerFactory(() => OneItemBloc(getOneItemUseCase: sl()));

  sl.registerFactory(
    () => RequestBloc(
      showAllRegistrationRequestUseCase: sl(),
      updateRequestStatusUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => InstallmentsRequestBloc(
      showAllInstallmentsRequetUsecase: sl(),
      updateRequestInstallmentsStatusUseCase: sl(),
    ),
  );
  sl.registerFactory(() => OrdersSettingsBloc());
  sl.registerFactory(() => PointSettingsBloc());
  sl.registerFactory(() => InstallmentsSettingsBloc());
  sl.registerFactory(() => ItemsSupplierBloc(getItemsBySupplierUseCase: sl()));

  // Usecases

  sl.registerLazySingleton(() => GetItemsBySupplierUseCase(sl()));
  sl.registerLazySingleton(() => DeleteSupplierUsecase(sl()));
  sl.registerLazySingleton(() => UpdateRequestInstallmentsStatusUseCase(sl()));
  sl.registerLazySingleton(() => ShowAllInstallmentsRequetUsecase(sl()));
  sl.registerLazySingleton(() => DeleteItemUsecase(sl()));
  sl.registerLazySingleton(() => AddSupplierUseCase(sl()));
  sl.registerLazySingleton(() => RegisterForWarehouseKeeper(sl()));
  sl.registerLazySingleton(() => GetSuppliersUseCase(sl()));
  sl.registerLazySingleton(() => FetchCategory(sl()));
  sl.registerLazySingleton(() => AddSubCategoryOrCategory(sl()));
  sl.registerLazySingleton(() => AddItemUseCase(sl()));
  sl.registerLazySingleton(() => AddUnitUseCase(sl()));
  sl.registerLazySingleton(() => GetAllItemsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateRequestStatusUseCase(sl()));
  sl.registerLazySingleton(() => GetAllUnitsUseCase(sl()));
  sl.registerLazySingleton(() => GetOneItemUseCase(sl()));
  sl.registerLazySingleton(() => ShowAllRegistrationRequestUseCase(sl()));
  sl.registerLazySingleton(() => GetCompletedOrders(sl()));
  sl.registerLazySingleton(() => GetPendingOrders(sl()));
  sl.registerLazySingleton(() => GetNotifications(sl()));
  sl.registerLazySingleton(() => MarkNotificationAsRead(sl()));
  sl.registerLazySingleton(() => SendFcmToken(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<CategoryRepository>(
    () => TreeRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<SupplierRepository>(
    () => SupplierRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<Repository>(
    () => RepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  sl.registerLazySingleton<RegistrationRequestRepository>(
    () => RegistrationRequestRepositoryImpl(
      remoteDataSourceSettings: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  // Datasources

  sl.registerLazySingleton<TreeRemoteDataSource>(
    () => TreeRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<SupplierRemoteDataSource>(
    () => SupplierRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<RemoteDataSourceSettings>(
    () => RemoteDataSourceSettingsImpl(client: sl()),
  );
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl()),
  );
}
