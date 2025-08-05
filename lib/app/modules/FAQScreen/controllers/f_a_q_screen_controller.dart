import 'package:get/get.dart';

class FAQScreenController extends GetxController {
  // List to manage the state of the expanded tiles
  var expandedTile = [false, false, false, false].obs;

  // Method to toggle the expanded state of a tile
  void toggleTile(int index) {
    expandedTile[index] = !expandedTile[index];
  }
}
