import 'dart:async';
import 'package:flutter/material.dart';
class AppDebouncer {
  final int milliseconds;
  Timer? _timer;
  AppDebouncer({required this.milliseconds});
  void run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}
// class AppDebouncer {
//   final int milliseconds;
//   Timer? _timer;
//
//   AppDebouncer({required this.milliseconds});
//
//   void run(VoidCallback action) {
//     print('Debouncer run method called'); // Debug print
//     if (_timer != null) {
//       print('Cancelling previous timer'); // Debug print
//       _timer!.cancel();
//     }
//     _timer = Timer(Duration(milliseconds: milliseconds), () {
//       print('Executing debounced action'); // Debug print
//       action();
//     });
//   }
//   bool isDebouncing() {
//     return _timer?.isActive ?? false;
//   }
// }