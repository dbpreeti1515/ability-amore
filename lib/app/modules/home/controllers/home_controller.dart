import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/home/views/widgets/home_content.dart';
import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/match_preference_screen.dart';
import 'package:ability_amore/app/modules/userDetailScreen/views/user_detail_screen_view.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:swipe_cards/draggable_card.dart';
import 'package:swipe_cards/swipe_cards.dart';

class HomeController extends GetxController {
  static HomeController instance = Get.find();
  RxBool isLoading = false.obs;
  RxBool isRefresh = false.obs;
  RxBool isStackFinish = false.obs;
  final UserRepository _userRepository =
      UserRepository(); // Initialize UserRepository
  Rx<UserModel?> userData = Rx<UserModel?>(null); // Observable UserModel
  // Rx<UserModel?> currentUserData = Rx<UserModel?>(null); // Observable UserModel
  RxList<UserModel> usersList =
      RxList<UserModel>([]); // Observable list of users
  List<String> targetedUserForUndo = [];
  GlobalUserController userController = Get.find<GlobalUserController>();

  @override
  void onInit() async {
    super.onInit();
    fetchUserData();
    fetchAllUsers();
// Fetch the user data on initialization
    pageController.addListener(() {
      if (isStackFinish.value) {
        // Prevent switching by setting the page back to its current page
        pageController.jumpToPage(pageController.page!.round());
      }
    });
  }

  void setCanSwitchPage(bool value) {
    isStackFinish.value = value;
    update();
  }

  Rxn<MatchPreferenceModel> matchPreferences = Rxn<MatchPreferenceModel>();

  void bindCurrentUser() {
    // Bind to the userController's currentUser so that it updates automatically
    ever(userController.currentUser, (user) {
      userData.value = user;
      userData
          .refresh(); // This refresh ensures any listeners or UI tied to currentUserData will update
    });
    ever(userController.matchPreferences, (user) {
      matchPreferences.value = user;
      matchPreferences.refresh();
    });
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;
    matchPreferences.value = userController.matchPreferences.value;

    bindCurrentUser();
    // String userIdd = FirebaseAuth.instance.currentUser?.uid ?? '';
    // try {
    //   String userId =
    //       userIdd; // Replace this with actual userId (you can get it from auth)
    //   UserModel? fetchedUser = await _userRepository.getUserById(userId);
    //   if (fetchedUser != null) {
    //     userData.value = fetchedUser;
    //     print("User data fetched: ${userData.value?.name}");
    //
    //     // Update observable user data
    //   }
    // } catch (e) {
    //   // Handle errors if needed
    //   print("Error fetching user data: $e");
    // }
  }

  Future<void> fetchAllUsers() async {
    isLoading.value = true;
    try {
      List<UserModel> fetchedUsers =
          await _userRepository.getAllUsersWithCompletedProfiles();
      usersList.assignAll(fetchedUsers); // Update observable user list
      if(usersList.isEmpty){
        isStackFinish.value = true;
      }
      _initializeSwipeItems();
      isLoading.value = false;
    } catch (e) {
      print("Error fetching all users: $e");
    }
  }


  Future<void> refreshUsers() async {
    isRefresh.value = true;
    isStackFinish.value = false;
    try {
      // Fetch new users from the repository
      List<UserModel> fetchedUsers =
          await _userRepository.getAllUsersWithCompletedProfiles();
      usersList.assignAll(fetchedUsers); // Update observable user list

      // Clear and reinitialize swipe items
      swipeItems.clear();
      _initializeSwipeItems(); // Reinitialize swipe items

      // Reset index to avoid range errors
      index.value = 0;

      isRefresh.value = false;
    } catch (e) {
      print("Error fetching all users: $e");
      isRefresh.value = false;
    }
  }

  Future likeUser(String userId) async {
    try {
      await _userRepository.likeUser(userId).then((value) {
        matchEngine.currentItem?.like();
        showHearts();
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
      });
    } catch (e) {
      MySnackBar.showToast(message: e.toString());
    }
  }

  Future superLikeUser(String userId) async {
    try {
      await _userRepository.superLikeUser(userId).then((value) {
        matchEngine.currentItem?.superLike();
        showStars();
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
      });
    } catch (e) {
      MySnackBar.showToast(message: e.toString());
    }
  }

  Future dislikeUser(String userId) async {
    try {
      await _userRepository.dislikeUser(userId).then((value) {
        matchEngine.currentItem?.nope();
      }).catchError((e) {
        MySnackBar.showToast(message: e.toString());
      });
    } catch (e) {
      MySnackBar.showToast(message: e.toString());
    }
  }

  // Reactive variables for UI binding

  var minAgeRange = 24.0.obs;
  var maxAgeRange = 28.0.obs;
  var distanceRange = 10.0.obs;
  RxString whomToConnectWidth = ''.obs;
  RxString whatAreYouSearchingFor = ''.obs;
  TextEditingController height = TextEditingController();
  var heightFormat = 'Feet'.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;
  var exercise = ''.obs;
  var disability = ''.obs;
  bool isProfileComplete = true;

  void getUserMatchPreferences(var controller) async {
    if (matchPreferences != null) {
      String heightString = matchPreferences.value!.heightFormat;
      RegExp regExp = RegExp(r'([0-9.]+)\s*(\D+)');
      var match = regExp.firstMatch(heightString);
      if (match != null) {
        String number = match.group(1)!; // The number part
        String unit = match.group(2)!.trim(); // The string part (unit)
        height.text = number;
        heightFormat.value = unit;
      } else {
        print("Invalid input");
        MySnackBar.showToast(message: 'Invalid input');
      }
      // String heightString = matchPreferences.value!.heightFormat;
      // RegExp regExp = RegExp(r'^(\d+)\s*(\w+)$');
      // Match? match = regExp.firstMatch(heightString);
      // if (match != null) {
      //   String heightValue = match.group(1) ?? '';
      //   String heightUnit = match.group(2) ?? '';
      //   height.text = heightValue;
      //   heightFormat.value = heightUnit;
      // }
      print(matchPreferences.value!.heightFormat);
      minAgeRange.value = double.parse(matchPreferences.value!.minAgeRange);
      maxAgeRange.value = double.parse(matchPreferences.value!.maxAgeRange);
      distanceRange.value = double.parse(matchPreferences.value!.distanceRange);
      whomToConnectWidth.value = matchPreferences.value!.gender;
      whatAreYouSearchingFor.value = matchPreferences.value!.searchingFor;
      smoking.value = matchPreferences.value!.smoking;
      alcohol.value = matchPreferences.value!.alcohol;
      exercise.value = matchPreferences.value!.exercise;
      disability.value = matchPreferences.value!.disability;

      Get.to(MatchPreferencesScreen(controller: controller));
    } else {
      print('No match preferences found.');
    }
  }

  void saveToFirestore() async {
    isLoading.value = true;
    try {
      String heightString = '${height.text} ${heightFormat.value}';
      MatchPreferenceModel preferences = MatchPreferenceModel(
          minAgeRange: minAgeRange.value.toString(),
          maxAgeRange: maxAgeRange.value.toString(),
          distanceRange: distanceRange.value.toString(),
          gender: whomToConnectWidth.value,
          searchingFor: whatAreYouSearchingFor.value,
          heightFormat: heightString,
          smoking: smoking.value,
          alcohol: alcohol.value,
          exercise: exercise.value,
          disability: disability.value,
          isGlobalSearch: true);
      await _userRepository
          .updateMatchPreferences(preferences)
          .then((value) async {
        MySnackBar.showSuccess(message: 'Preferences updated successfully');
        await userController.loadUserMatchPreferences();
        Get.back();
        isLoading.value = false;
      }).catchError((e) {
        MySnackBar.showError(message: 'Failed to update preferences: $e');
        isLoading.value = false;
      });
    } catch (e) {
      MySnackBar.showError(message: 'Failed to update preferences: $e');
      isLoading.value = false;
    }
  }

  void updateRange(double min, double max) {
    minAgeRange.value = min;
    maxAgeRange.value = max;
  }

  void updateDistanceRange(double value) {
    distanceRange.value = value;
  }

  RxInt index = 0.obs;
  var selectedIndex = 0.obs;
  PageController pageController = PageController();
  RxDouble currentPage = 0.0.obs;

  List<SwipeItem> swipeItems = [];
  var swipeValue = ''.obs;

  void goToFirstPage({String? from, String? userId}) {
    pageController.jumpToPage(0);
    if (from != null && userId != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (from == 'dislike') {
          dislikeUser(userId);
        } else if (from == 'like') {
          likeUser(userId);
        } else if (from == 'superLike') {
          superLikeUser(userId);
        }
      });
    }
  }

  void goToSecondPage() {
    pageController.jumpToPage(1);
  }

  List pageSections = [
    const SwipeCardWidget(),
    UserDetailScreenView(
      from: 'fromHome',
    )
  ];

  void iniliatizePage(UserModel userDetail) {
    pageSections = [
      const SwipeCardWidget(),
      UserDetailScreenView(
        from: 'fromHome',
        userData: userDetail,
      )
    ];
  }

  void nextCard() {
    index.value++;
  }

  @override
  void onClose() {
    pageController?.dispose();
    super.onClose();
  }

  // final List<String> images = [
  //   'assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/dummyImages/Frame 48095569.png',
  //   'assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/dummyImages/Frame 48095569.png','assets/images/user_image.png',
  //   'assets/images/a.png',
  //   'assets/images/b.png',
  //   'assets/images/c.png',
  //   'assets/dummyImages/Frame 48095569.png'
  // ];
  // List.generate(28, (_) => );
  late MatchEngine matchEngine;

  void _initializeSwipeItems() {
    for (int i = 0; i < usersList.length; i++) {
      swipeItems.add(SwipeItem(
        content: usersList[i],
        likeAction: () {
          showHearts();
          swipeValue.value = 'Like';
          swipeValue.value = '';
          UserRepository().likeUser(usersList[i].uid);
          targetedUserForUndo.add(usersList[i].uid);
        },
        nopeAction: () {
          swipeValue.value = 'Dislike';
          swipeValue.value = '';
          UserRepository().dislikeUser(usersList[i].uid);
          targetedUserForUndo.add(usersList[i].uid);
        },
        superlikeAction: () {
          showStars();
          swipeValue.value = 'Super Like';
          swipeValue.value = '';
          UserRepository().superLikeUser(usersList[i].uid);
          targetedUserForUndo.add(usersList[i].uid);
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
