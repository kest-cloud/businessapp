import 'dart:convert';

import 'package:flutter/services.dart';

abstract class BusinessRemoteDatasource {
  Future<List<dynamic>> getBusinessCards();
}

class BusinessRemoteDatasourceImpl extends BusinessRemoteDatasource {
  BusinessRemoteDatasourceImpl();

  @override
  Future<List<dynamic>> getBusinessCards() async {
    final String response = await rootBundle.loadString(
      'assets/data/business.json',
    );
    final List<dynamic> data = jsonDecode(response);

    return data;
  }
}
