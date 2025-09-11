import 'dart:convert';

import 'package:businessesapp/core/failure.dart';
import 'package:businessesapp/features/data/datasource/business_datasource.dart';
import 'package:businessesapp/features/data/datasource/repository/localstorage.dart';
import 'package:businessesapp/features/data/repository/business_repo.dart';
import 'package:businessesapp/features/data/repository/entity/business_model.dart';

import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class BusinessRepositoryImpl implements BusinessRepository {
  BusinessRepositoryImpl({
    required this.remoteDatasource,
    required this.localStorage,
  });

  final BusinessRemoteDatasource remoteDatasource;
  final LocalStorage localStorage;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  @override
  List<Business>? businessesRepo;

  @override
  Future<Either<Failure, List<Business>>> getBusinessCards() async {
    try {
      var response = await remoteDatasource.getBusinessCards();

      final businesses = response.map((e) => Business.fromJson(e)).toList();

      localStorage.saveSecureString(
        key: "businessList",
        value: jsonEncode(businesses),
      );

      final businessesString = await localStorage.getSecureString(
        key: "businessList",
      );

      businessesRepo =
          (jsonDecode(businessesString ?? "") as List<dynamic>)
              .map((e) => Business.fromJson(e))
              .toList();
      return Right(businesses);
    } catch (e) {
      print(e);
      print(e);
      return Left(Failure(message: e.toString()));
    }
  }
}
