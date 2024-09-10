import 'package:ability_amore/app/modules/home/views/widgets/home_content.dart';
import 'package:ability_amore/app/modules/userDetailScreen/views/user_detail_screen_view.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:swipe_cards/draggable_card.dart';
import 'package:swipe_cards/swipe_cards.dart';
class HomeController extends GetxController {
  static HomeController instance = Get.find();
  RxInt index = 0.obs;
  var selectedIndex = 0.obs;
  PageController pageController = PageController();
  RxDouble currentPage = 0.0.obs;

  List<SwipeItem> swipeItems = [];
  var swipeValue = ''.obs;


  void goToFirstPage() {
    pageController.jumpToPage(0);
  }
  void goToSecondPage() {
    pageController.jumpToPage(1);
  }

  final List pageSections = [const SwipeCardWidget(), UserDetailScreenView(from: 'fromHome',)];
  void nextCard() {
    index.value++;
  }


  @override
  void onInit() {
    super.onInit();
    _initializeSwipeItems();

  }

  @override
  void onClose() {
    pageController?.dispose();

    super.onClose();
  }
  final List<String> images = [
    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png',
    'assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png','assets/images/user_image.png',
    'assets/images/a.png',
    'assets/images/b.png',
    'assets/images/c.png',
    'assets/dummyImages/Frame 48095569.png'
  ];
  // List.generate(28, (_) => );
  late MatchEngine matchEngine;
  void _initializeSwipeItems() {
    for (int i = 0; i < images.length; i++) {
      swipeItems.add(SwipeItem(
        content: images[i],
        likeAction: () {
          showHearts();
          swipeValue.value = 'Like';
          swipeValue.value = '';
        },
        nopeAction: () {
          swipeValue.value = 'Dislike';
          swipeValue.value = '';
        },
        onSlideUpdate: (SlideRegion? region) async {
          if (region == SlideRegion.inSuperLikeRegion) {
            showStars();
            swipeValue.value = 'Super Like';
            swipeValue.value = '';
          } else if (region == SlideRegion.inLikeRegion) {
            swipeValue.value = 'Like';
            showHearts();
          } else if (region == SlideRegion.inNopeRegion) {
            swipeValue.value = 'Dislike';
          } else if (region == null) {
            swipeValue.value = '';
          }
        },

        superlikeAction: () {
          showStars();
          swipeValue.value = 'Super Like';
          swipeValue.value = '';
        },
      ));
    }
    matchEngine = MatchEngine(swipeItems: swipeItems);
  }




  var showingStars = false.obs;
  var showingHearts = false.obs;



  void showStars() {
    showingStars.value = true;
    Future.delayed(const Duration(milliseconds: 3000), () {
      showingStars.value = false;
    });
  }

  void showHearts() {
    showingHearts.value = true;
     Future.delayed(const Duration(milliseconds: 1000), () {
       showingHearts.value = false;
     });
  }
}
