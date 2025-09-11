import 'package:businessesapp/features/data/datasource/business_datasource.dart';
import 'package:businessesapp/features/data/datasource/repository/business_repo.dart';
import 'package:businessesapp/features/data/datasource/repository/localstorage.dart';
import 'package:businessesapp/features/data/repository/business_repo.dart';
import 'package:businessesapp/features/presentation/notifier/business_notifier.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

GetIt getIt = GetIt.instance;

Future<void> setUp() async {
  ///network
  BaseOptions options = BaseOptions(
    baseUrl: "",
    receiveDataWhenStatusError: true,
    sendTimeout: const Duration(seconds: 30),
    connectTimeout: const Duration(seconds: 30),
    // 60 seconds
    receiveTimeout: const Duration(seconds: 25), // 60 seconds
  );

  var dio = Dio(options);

  getIt.registerLazySingleton<Dio>(() => dio);

  var fluttersecuredstorage = const FlutterSecureStorage();
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => fluttersecuredstorage,
  );

  getIt.registerLazySingleton<LocalStorage>(
    () => LocalStorageImpl(secureStorage: getIt()),
  );

  // datasource

  getIt.registerLazySingleton<BusinessRemoteDatasource>(
    () => BusinessRemoteDatasourceImpl(),
  );

  // repo

  getIt.registerLazySingleton<BusinessRepository>(
    () => BusinessRepositoryImpl(
      remoteDatasource: getIt(),
      localStorage: getIt(),
    ),
  );

  ////////////
  ////////////
  ////////////
  // Notifier

  getIt.registerLazySingleton<BusinessNotifier>(
    () => BusinessNotifier(getIt()),
  );
}
