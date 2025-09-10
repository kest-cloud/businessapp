import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

GetIt getIt = GetIt.instance;

Future<void> setUp() async {
  ///network
  BaseOptions options = BaseOptions(
    baseUrl: "${dotenv.env['baseUrl']}",
    receiveDataWhenStatusError: true,
    sendTimeout: const Duration(seconds: 30),
    connectTimeout: const Duration(seconds: 30),
    // 60 seconds
    receiveTimeout: const Duration(seconds: 25), // 60 seconds
  );




  var dio = Dio(options);

  getIt.registerLazySingleton<Dio>(() => dio);
  dio.interceptors.add(interceptor);


  var fluttersecuredstorage = const FlutterSecureStorage();
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => fluttersecuredstorage,
  );

  //storage
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingletonAsync<SharedPreferences>(() async {
    return sharedPreferences;
  });
 
  // datasource
  getIt.registerLazySingleton<NetworkRequester>(
    () => NetworkRequester(dio: getIt()),
  );



  

 

  // getIt.registerLazySingleton<CategoryRemoteDatasource>(
  //   () => CategoryRemoteDatasourceImpl(networkRequester: getIt()),
  // );

  getIt.registerLazySingleton<CustomerRemoteDatasource>(
    () => CustomerRemoteDatasourceImpl(networkRequester: getIt()),
  );

  getIt.registerLazySingleton<VendorRemoteDatasource>(
    () => VendorRemoteDatasourceImpl(networkRequester: getIt()),
  );

  getIt.registerLazySingleton<ITransactionsRemoteDateSource>(
    () => TransactionsRemoteDataSource(networkRequester: getIt()),
  );
  getIt.registerLazySingleton<SettingsRemoteDatasource>(
    () => SettingsRemoteDatasourceImpl(networkRequester: getIt()),
  );

  getIt.registerLazySingleton<ISuspendedRemoteDataSource>(
    () => SuspendedRemoteDataSource(networkRequester: getIt()),
  );

  getIt.registerLazySingleton<IWasteRemoteDatasource>(
    () => WasteRemoteDatasourceImpl(networkRequester: getIt()),
  );
  //invoice
  getIt.registerLazySingleton<IInvoiceRemoteDateSource>(
    () => InvoiceRemoteDateSource(networkRequester: getIt()),
  );
  getIt.registerLazySingleton<InvoiceNotifier>(() => InvoiceNotifier(getIt()));
  getIt.registerLazySingleton<IInvoiceRepo>(
    () => InvoiceRepoImpl(Invoiceremotedatasource: getIt()),
  );
 
 
  // repo

  // getIt.registerLazySingleton<CategoryRepository>(
  //   () => CategoryRepositoryImpl(remoteDatasource: getIt()),
  // );

  ////////////
  ////////////
  ////////////
  // Notifier

  // getIt.registerLazySingleton<BusinessNotifier>(
  //     () => BusinessNotifier(repository: getIt()));
}
