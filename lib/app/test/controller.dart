import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CardSliderController extends GetxController {
  RxInt currentIndex = 0.obs;
  final List<String> cardList = [
    'assets/images/2.png',
    'assets/images/3.png',
    'assets/images/4.png',
    'assets/images/5.png',
  ];
  void nextCard() {
    currentIndex.value = ((currentIndex.value + 1) % cardList.length) as int;
  }
}