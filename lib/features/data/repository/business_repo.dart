import 'package:businessesapp/core/failure.dart';
import 'package:businessesapp/features/data/repository/entity/business_model.dart';
import 'package:dartz/dartz.dart';

abstract class BusinessRepository {
  List<Business>? businessesRepo;
  Future<Either<Failure, List<Business>>> getBusinessCards();
}
