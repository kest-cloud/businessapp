import 'package:businessesapp/features/data/repository/business_repo.dart';
import 'package:businessesapp/features/data/repository/entity/business_model.dart';
import 'package:flutter/material.dart';

class BusinessNotifier extends ChangeNotifier {
  final BusinessRepository _repository;

  BusinessNotifier(this._repository);

  List<Business>? businessList;
  set setBusinessList(List<Business>? businessListt) {
    businessList = businessListt;
    notifyListeners();
  }

  WithStates withStates = WithStates.idle;
  setWithStates(WithStates state) {
    withStates = state;
    notifyListeners();
  }

  Future<void> getBusinessCards() async {
    setWithStates(WithStates.loading);
    notifyListeners();

    final data = await _repository.getBusinessCards();
    data.fold(
      (failure) {
        print(failure);
        setWithStates(WithStates.error);
        notifyListeners();
      },
      (right) {
        setBusinessList = right;
        print(right);
        print(businessList);
        setWithStates(WithStates.success);
        notifyListeners();
      },
    );
  }
}

enum WithStates {
  loading,
  success,
  error,
  idle;

  bool get isLoading => this == WithStates.loading;

  bool get isSuccess => this == WithStates.success;

  bool get isError => this == WithStates.error;

  bool get isIdle => this == WithStates.idle;
}
