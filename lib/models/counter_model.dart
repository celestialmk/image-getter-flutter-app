import 'package:flutter/material.dart';

class CounterModel extends ChangeNotifier {
  // int _counter = 3;

  // int get counter => _counter;

  // set counter(int value) {
  //   _counter = value;
  //   notifyListeners();
  // }

  final ValueNotifier<int> counter = ValueNotifier(0);
  final TextEditingController controller = TextEditingController();
}
