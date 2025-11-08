import 'package:flutter/material.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/model/cancelled/cancelled.dart';
import 'package:physio/services/server.dart';

class CancelledController with ChangeNotifier {
  ApiHelper apiHelper = ApiHelper();

  CancelledController() {
    getCancelled();
  }

  List<CancelledData>? _data;
  List<CancelledData>? get data => _data;

  getCancelled() async {
    var response = await apiHelper.getmetheod(url: AppUrls.cancelled);
    if (response.isSuccessfull) {
      var tempdata = CancelledModel.fromJson(response.data);
      _data = tempdata.data;
    }
    notifyListeners();
  }
}
