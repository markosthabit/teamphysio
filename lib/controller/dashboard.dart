import 'package:flutter/material.dart';

class DashBoardController with ChangeNotifier {
  int _currentindex = 0;
  int get currentinde => _currentindex;
  changeIndex(index) {
    _currentindex = index;
    notifyListeners();
  }


}
