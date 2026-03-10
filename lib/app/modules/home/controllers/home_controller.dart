import 'package:ability_amore/app/data/services/callServiceInitializer.dart';
import 'package:ability_amore/app/global_controllers/globalUserController.dart';
import 'package:ability_amore/app/modules/home/views/widgets/home_content.dart';
import 'package:ability_amore/app/commanModels/matchPreferencesModel.dart';
import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/views/screen/match_preference_screen.dart';
import 'package:ability_amore/app/modules/userDetailScreen/views/user_detail_screen_view.dart';
import 'package:ability_amore/app/repository/auth_repository.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:no_screenshot/no_screenshot.dart';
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
  RxList<UserModel> usersList =
      RxList<UserModel>([]); // Observable list of users
  RxList<UserModel> AllusersList = RxList<UserModel>([]);

  List<String> targetedUserForUndo = [];
  GlobalUserController userController = Get.find<GlobalUserController>();
  Rxn<MatchPreferenceModel> matchPreferences = Rxn<MatchPreferenceModel>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxInt remainingLikes = 0.obs;
  final RxInt totalLikesPerDay = 0.obs;
  final RxInt totalSuperLikesPerDay = 0.obs;
  final RxInt remainingSuperLikes = 0.obs;
  RxBool isReachedMaxLimitOfLike = false.obs;
  RxBool isReachedMaxLimitOfSuperLike = false.obs;
  final _noScreenshot = NoScreenshot.instance;

  @override
  void onInit() async {
    super.onInit();
    // _handleLocationPermission();
    disableScreenshot();
    fetchUserData();

    fetchAllUsers();

    // if(FirebaseAuthService().AppStatus?.value??false){
    //
    // }else{
    //   fetchuser();
    //
    // }
    pageController.addListener(() {
      if (isStackFinish.value) {
        pageController.jumpToPage(pageController.page!.round());
      }
    });
  }

  // var hasOverlayPermission = true.obs;

  // Future<void> _checkOverlayPermission() async {
  //   bool granted = await CallServiceInitializer.checkOverlayPermission();
  //   print(granted);
  //   hasOverlayPermission.value = granted;
  //   hasOverlayPermission.refresh();
  // }
  // void openAppSettingsToGrantPermission() async {
  //   await CallServiceInitializer.openAppSettingsToGrantPermission().then((value) {
  //     _checkOverlayPermission(); // Recheck after opening the settings
  //     print("#################################");
  //   },);
  // }
  // Method to fetch all users from Firestore

  //block screenshot
  Future<void> disableScreenshot() async {
    bool result = await _noScreenshot.screenshotOff();
    print('Screenshot Off: $result');
  }

  Future<void> refreshUsers() async {
    isRefresh.value = true;
    isStackFinish.value = false;
    try {
      List<UserModel> fetchedUsers =
          await _userRepository.getAllUsersWithCompletedProfiles();
      usersList.assignAll(fetchedUsers); // Update observable user list
      if (fetchedUsers.isEmpty) {
        isStackFinish.value = true;
      }
      swipeItems.clear();
      initializeSwipeItems();
      index.value = 0;
      isRefresh.value = false;
    } catch (e) {
      print("Error fetching all users: $e");
      isRefresh.value = false;
    }
  }

  Future<void> fetchUserData() async {
    userData.value = userController.currentUser.value;
    matchPreferences.value = userController.matchPreferences.value;

    if (userData.value == null || (userData.value?.uid.isEmpty ?? true)) {
      print('⚠️ Current user is empty — skipping CallServiceInitializer');
    }
    // await CallServiceInitializer.initialize(
    //     userData.value?.uid ??"", userData.value?.name   ?? 'Guest',
    //     forceReinitialize: true);
    bindCurrentUser();
  }

  void bindCurrentUser() {
    ever(userController.currentUser, (user) async {
      userData.value = user;
      remainingLikes.value = userData.value?.remainingLikes ?? 0;
      totalLikesPerDay.value = userData.value?.totalLikesPerDay ?? 0;
      totalSuperLikesPerDay.value = userData.value?.totalSuperLikesPerDay ?? 0;
      remainingSuperLikes.value = userData.value?.remainingSuperLikes ?? 0;
      print(userData.value?.subscriptionPlan);
      print(remainingLikes.value);
      print(totalLikesPerDay.value);

      isReachedMaxLimitOfLike.value =
          (userData.value?.subscriptionPlan != SubscriptionPlan.Platinum)
              ? remainingLikes <= 0
              : false;
      print('^^^^^^^^^^^^^^^^^^^^^^^^%%%^^%^%^%^^%^^%^^%%^^%^^%^%^');

      print(isReachedMaxLimitOfLike.value);
      // if (userData.value?.subscriptionPlan != SubscriptionPlan.Platinum) {
      //   if (remainingLikes <= 0) {
      //     isReachedMaxLimitOfLike.value = true;
      //   }
      //   else{
      //     isReachedMaxLimitOfLike.value = false;
      //   }
      // }else{
      //   isReachedMaxLimitOfLike.value = false;
      // }
      isReachedMaxLimitOfSuperLike.value = remainingSuperLikes <= 0;

      // if (remainingSuperLikes <= 0) {
      //   isReachedMaxLimitOfSuperLike.value = true;
      // }else{
      //   isReachedMaxLimitOfSuperLike.value = false;
      // }
      await CallServiceInitializer.initialize(
          userData.value?.uid ?? "", userData.value?.name ?? 'Guest',
          forceReinitialize: true);

      userData.refresh();
    });
    ever(userController.matchPreferences, (user) {
      matchPreferences.value = user;
      matchPreferences.refresh();
    });
  }

  void setCanSwitchPage(bool value) {
    isStackFinish.value = value;
    update();
  }

  Future<void> fetchAllUsers({String? userId}) async {
    isLoading.value = true;
    try {
      print("User list fetching");

      List<UserModel> fetchedUsers =
          await _userRepository.getAllUsersWithCompletedProfiles();

      // Assign the fetched users to the observable list
      usersList.assignAll(fetchedUsers);

      // Print the fetched users list
      print("User list fetched successfully: $fetchedUsers");

      // If the list is empty, set isStackFinish to true
      if (usersList.isEmpty) {
        isStackFinish.value = true;
      }

      // Initialize the swipe items
      initializeSwipeItems();

      isLoading.value = false;
    } catch (e) {
      print("Error fetching all users: $e");
      isLoading.value = false;
    }
  }

  Future<void> fetchuser() async {
    isLoading.value = true;
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;

      if (currentUserId == null) {
        MySnackBar.showError(message: 'No user logged in.');
        return;
      }

      print("User list fetching");

      // Fetch all users from the 'users' collection without filtering
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('users').get();

      print("FetchedHome ${snapshot.docs.length} users from Firestore.");

      if (snapshot.docs.isEmpty) {
        print("No users found in Firestore.");
        MySnackBar.showError(message: 'No users found.');
        return;
      }

      // Store the fetched raw Firestore data in a simple list of maps
      List<Map<String, dynamic>> fetchedUsersData = snapshot.docs.map((doc) {
        print("User data: ${doc.data()}"); // Debugging print statement
        return doc.data()
            as Map<String, dynamic>; // Store raw Firestore data as a map
      }).toList();

      // Now pass the fetched list (raw Firestore data) to the observable list AllusersList
      // AllusersList.assignAll(fetchedUsersData);

      print("User list fetched successfully: $fetchedUsersData");
    } catch (e) {
      print("Error fetching users: $e");
      MySnackBar.showError(message: 'Error fetching users: $e');
    } finally {
      isLoading.value = false;
    }
  }

  bool skip = true;

  Future updateIsGlobalSearch() async {
    skip = true;
    User? user = await FirebaseAuthService().getCurrentUser();
    if (matchPreferences.value!.isGlobalSearch) {
      skip = await _handleLocationPermission();
    }

    if (skip) {
      matchPreferences.value = matchPreferences.value!
          .copyWith(isGlobalSearch: !matchPreferences.value!.isGlobalSearch);
      try {
        await _firestore
            .collection('match_preferences')
            .doc(user!.uid)
            .set(matchPreferences.value!.toMap());
        userController.loadUserMatchPreferences();
        refreshUsers();
      } catch (e) {
        MySnackBar.showToast();
      }
    }
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;
    // isPermissionGranted = false;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings(); // Open location settings
      return false;
    }

    // Check location permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // isGlobalSearchEnabled = true;
      // await   updateGlobalSearch();
      // _fetchUserPreferences(_auth.currentUser!.uid);
      showAlertBox();
      return false;
    }

    // isGlobalSearchEnabled = false;
    // isPermissionGranted =true;
    return true;
  }

  showAlertBox() {
    return showDialog(
      context: Get.context!,
      builder: (context) {
        return AlertDialog(
          title: Text('Location Permission Denied'),
          content:
              Text('Please grant location permission to access your location.'),
          actions: [
            TextButton(
              onPressed: () async {
                await Geolocator.openAppSettings(); // Navigate to app settings
                Get.back();
              },
              child: Text('Allow'),
            ),
            TextButton(
              onPressed: () {
                print("Global search canceled");
                skip = false;
                Get.back();
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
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

  var minAgeRange = 24.0.obs;
  var maxAgeRange = 28.0.obs;
  var distanceRange = 10.0.obs;
  RxString whomToConnectWidth = ''.obs;
  RxString whatAreYouSearchingFor = ''.obs;
  TextEditingController height = TextEditingController();
  var heightFormat = 'cm'.obs;
  var smoking = ''.obs;
  var alcohol = ''.obs;
  var exercise = ''.obs;
  var disability = ''.obs;
  bool isProfileComplete = true;
  var isGlobalSearch = true.obs;

  void getUserMatchPreferences(var controller) async {
    if (matchPreferences != null) {
      String heightString = matchPreferences.value!.heightFormat;
      if (heightString.isNotEmpty) {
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
      } else {}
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
      isGlobalSearch.value = matchPreferences.value!.isGlobalSearch;
      Get.to(MatchPreferencesScreen(
        controller: controller,
        fromWhere: 'HOME',
      ));
    } else {
      print('No match preferences found.');
    }
  }

  void saveToFirestore() async {
    isLoading.value = true;
    try {
      String heightString = '';
      if (height.text.isNotEmpty) {
        heightString = '${height.text} ${heightFormat.value}';
      }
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
          isGlobalSearch: isGlobalSearch.value);
      await _userRepository
          .updateMatchPreferences(preferences)
          .then((value) async {
        Get.back();
        MySnackBar.showSuccess(message: 'Preferences updated successfully');
        await userController.loadUserMatchPreferences();
        refreshUsers();
        isLoading.value = false;
      }).catchError((e) {
        MySnackBar.showError(message: 'Failed to update preferences: $e');
        isLoading.value = false;
      });
      UserModel updatedUser = userController.currentUser.value!.copyWith(
        whatAreYouSearchingFor:
            whatAreYouSearchingFor.value, // Update this field
      );
      await _firestore
          .collection('users')
          .doc(updatedUser.uid)
          .update(updatedUser.toMap());
    } catch (e) {
      MySnackBar.showError(message: 'Failed to update preferences: $e');
      isLoading.value = false;
    }
  }

  void clearData() {
    smoking.value = '';
    alcohol.value = '';
    exercise.value = '';
    disability.value = '';
    height.clear();
    smoking.refresh();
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
    SwipeCardWidget(),
    UserDetailScreenView(
      from: 'fromHome',
    )
  ];

  void iniliatizePage(UserModel userDetail) {
    pageSections = [
      SwipeCardWidget(),
      UserDetailScreenView(
        from: 'fromHome',
        userData: userDetail,
      )
    ];
  }

  @override
  void onClose() {
    pageController?.dispose();
    super.onClose();
  }

  late MatchEngine matchEngine;

  void initializeSwipeItems() {
    if (usersList.isEmpty) {
      // showNoMoreUsersMessage();
      return;
    }
    for (int i = 0; i < usersList.length; i++) {
      // refresh when user buy subscription or when plan changes
      swipeItems.add(SwipeItem(
        content: usersList[i],
        likeAction: () {
          // For non-platinum users
          if (userData.value?.subscriptionPlan != SubscriptionPlan.Platinum) {
            remainingLikes.value--; // First, reduce the like count
            if (remainingLikes.value <= 0) {
              remainingLikes.value = 0; // prevent it from going negative
              isReachedMaxLimitOfLike.value = true;
              _userRepository.updateRemainingLikes(remainingLikes.value);
              return;
            }
            _userRepository.updateRemainingLikes(remainingLikes.value);
          }

          // Proceed with the like action for all plans
          showHearts();
          swipeValue.value = 'Like';
          swipeValue.value = '';
          UserRepository().likeUser(usersList[i].uid);
          targetedUserForUndo.add(usersList[i].uid);
        },

        // likeAction: () {
        //     showHearts();
        //     swipeValue.value = 'Like';
        //     swipeValue.value = '';
        //     UserRepository().likeUser(usersList[i].uid);
        //     targetedUserForUndo.add(usersList[i].uid);
        //     remainingLikes.value--; // Increment the like co
        //     _userRepository.updateRemainingLikes(remainingLikes.value);
        //     if (remainingLikes <= 0) {
        //       isReachedMaxLimitOfLike.value = true;
        //     }
        // },
        nopeAction: () {
          swipeValue.value = 'Dislike';
          swipeValue.value = '';
          UserRepository().dislikeUser(usersList[i].uid);
          targetedUserForUndo.add(usersList[i].uid);
        },
        superlikeAction: () {
          targetedUserForUndo.add(usersList[i].uid);
          if (remainingSuperLikes <= 0) {
            showSuperLikeLimitSheet();
            UserRepository()
                .undoActionWithoutTracking(targetedUserForUndo.last)
                .then((value) {
              targetedUserForUndo.removeLast();
              matchEngine.rewindMatch();
              userData.refresh();
            });
            return;
          }
          showStars();
          swipeValue.value = 'Super Like';
          swipeValue.value = '';
          UserRepository().superLikeUser(usersList[i].uid);
          remainingSuperLikes.value--; // Increment the like counter
          _userRepository.updateRemainingSuperLikes(remainingSuperLikes.value);
        },

        // onSlideUpdate: (SlideRegion? region) async {
        //

        //   if (region == SlideRegion.inSuperLikeRegion) {
        //     if (remainingSuperLikes > 0) {
        //       print("*******************************");
        //       showStars();
        //       swipeValue.value = 'Super Like';
        //       swipeValue.value = '';
        //     } else {
        //
        //       print("!!!!!!!!!!!!!!!!!!");
        //       UserRepository()
        //           .undoActionWithoutTracking(
        //           targetedUserForUndo.last)
        //           .then((value) {
        //         targetedUserForUndo.removeLast();
        //         matchEngine.rewindMatch();
        //       });
        //
        //     }
        //   } else if (region == SlideRegion.inLikeRegion) {
        //     swipeValue.value = 'Like';
        //     showHearts();
        //   } else if (region == SlideRegion.inNopeRegion) {
        //     swipeValue.value = 'Dislike';
        //   } else if (region == null) {
        //     swipeValue.value = '';
        //   }
        // }

        onSlideUpdate: (SlideRegion? region) async {
          print("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
          if (region != null) {
            print("Slide region: $region");
          } else {
            print("Swipe not in any region yet");
          }
          print(region);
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

  void showSuperLikeLimitSheet() {
    showModalBottomSheet(
      context: Get.context!,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final screenHeight = MediaQuery.of(context).size.height;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: screenHeight * 0.03,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: screenWidth * 0.1, // adaptive icon size
                ),
                SizedBox(height: screenHeight * 0.015),
                MySubHeadingText(
                  text: 'Superlike to Stand Out!',
                  fontSize: screenWidth * 0.05,
                  color: Colors.black,
                ),
                SizedBox(height: screenHeight * 0.01),
                MySubHeadingText(
                  text:
                      'Send a Superlike and show them you’re really interested.\nIt’s the best way to get noticed instantly.',
                  fontSize: screenWidth * 0.03,
                  color: Colors.black,
                ),
                SizedBox(height: screenHeight * 0.03),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButton(
                      text: "Maybe Later",
                      onPressed: () {
                        Get.back();
                      },
                      transparent: true,
                    ),
                    CustomButton(
                        text: "Upgrade Plan",
                        onPressed: () {
                          Get.back();
                          Get.toNamed(
                            Routes.SUBSCRIPTION_SCREEN,
                          );
                        }),
                    // Expanded(
                    //   child: OutlinedButton(
                    //     onPressed: () => Navigator.pop(context),
                    //     style: OutlinedButton.styleFrom(
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius:
                    //             BorderRadius.circular(screenWidth * 0.1),
                    //       ),
                    //       side: const BorderSide(color: Colors.pink),
                    //     ),
                    //     child: Text(
                    //       "Maybe Later",
                    //       style: TextStyle(
                    //         color: Colors.pink,
                    //         fontSize: screenWidth * 0.04,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(width: screenWidth * 0.03),
                    // Expanded(
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       Navigator.pop(context);
                    //       Get.toNamed('/subscription');
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       backgroundColor: Colors.pink,
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius:
                    //             BorderRadius.circular(screenWidth * 0.1),
                    //       ),
                    //     ),
                    //     child: Text(
                    //       "Explore Plan",
                    //       style: TextStyle(
                    //         fontSize: screenWidth * 0.04,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showMaxLikesMessage() {
    // Show a dialog indicating that the user has reached the max likes

    MySnackBar.showToast(
        message: "You've reached the maximum number of likes allowed.");

    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text("Like Limit Reached"),
    //     content: Text("You've reached the maximum number of likes allowed."),
    //     actions: <Widget>[
    //       TextButton(
    //         child: Text('OK'),
    //         onPressed: () {
    //           Navigator.of(context).pop();
    //         },
    //       ),
    //     ],
    //   ),
    // );
  }

  // void _initializeSwipeItems() {
  //   for (int i = 0; i < usersList.length; i++) {
  //     swipeItems.add(SwipeItem(
  //       content: usersList[i],
  //       likeAction: () {
  //         showHearts();
  //         swipeValue.value = 'Like';
  //         swipeValue.value = '';
  //         UserRepository().likeUser(usersList[i].uid);
  //         targetedUserForUndo.add(usersList[i].uid);
  //       },
  //       nopeAction: () {
  //         swipeValue.value = 'Dislike';
  //         swipeValue.value = '';
  //         UserRepository().dislikeUser(usersList[i].uid);
  //         targetedUserForUndo.add(usersList[i].uid);
  //       },
  //       superlikeAction: () {
  //         showStars();
  //         swipeValue.value = 'Super Like';
  //         swipeValue.value = '';
  //         UserRepository().superLikeUser(usersList[i].uid);
  //         targetedUserForUndo.add(usersList[i].uid);
  //       },
  //       onSlideUpdate: (SlideRegion? region) async {
  //         if (region == SlideRegion.inSuperLikeRegion) {
  //           showStars();
  //           swipeValue.value = 'Super Like';
  //           swipeValue.value = '';
  //         } else if (region == SlideRegion.inLikeRegion) {
  //           swipeValue.value = 'Like';
  //           showHearts();
  //         } else if (region == SlideRegion.inNopeRegion) {
  //           swipeValue.value = 'Dislike';
  //         } else if (region == null) {
  //           swipeValue.value = '';
  //         }
  //       },
  //     ));
  //   }
  //   matchEngine = MatchEngine(swipeItems: swipeItems);
  // }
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
// Variable to track number of likes
// int superLikeSwipeUpCount = 0;
// int maxFreeSwipeUps = 2;
