import 'package:businessesapp/core/failure.dart';
import 'package:businessesapp/features/data/datasource/repository/business_datasource.dart';
import 'package:businessesapp/features/data/repository/business_repo.dart';
import 'package:businessesapp/features/data/repository/entity/business_model.dart';

import 'package:dartz/dartz.dart';

class BusinessRepositoryImpl implements BusinessRepository {
  BusinessRepositoryImpl({required this.remoteDatasource});

  final BusinessRemoteDatasource remoteDatasource;

  @override
  Future<Either<Failure, List<Business>>> getBusinessCards() async {
    try {
      var response = await remoteDatasource.getBusinessCards();

      final businesses = response.map((e) => Business.fromJson(e)).toList();
      return Right(businesses);
    } catch (e) {
      return Left(Failure());
    }
  }
}
