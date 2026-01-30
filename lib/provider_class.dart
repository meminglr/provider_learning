import 'package:flutter/material.dart';

class NumberProviderModel extends ChangeNotifier {
  int number = 0;

  int readNumber() => number;

  void incareseNumber(int incraseValue) {
    number = number + incraseValue;
    notifyListeners();
  }

  void decraseNumber(int decraseNumber) {
    number = number - decraseNumber;
    notifyListeners();
  }
}
