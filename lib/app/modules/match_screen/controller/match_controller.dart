import 'package:ability_amore/app/commanModels/commentModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/matchesRepository.dart';
import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class MatchController extends GetxController with SingleGetTickerProviderMixin {
  static MatchController get instance => Get.find();
  RxList<UserModel> likedByUsers = <UserModel>[].obs;
  RxList<UserModel> superLikeByUsers = <UserModel>[].obs;
  RxList<ImageCommentModel> imagesWithComments = <ImageCommentModel>[].obs;
  RxBool isLoading = false.obs;
  var selectedIndex = 0.obs;
  final PageController pageController = PageController();
  late TabController tabController;
  final refreshController = RefreshController(initialRefresh: false);

  @override
  void refresh() async {
    await _loadTabData(selectedIndex.value)
        .then((value) => refreshController.refreshCompleted());
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);
    _loadInitialData();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  /// Loads the initial data when the controller is initialized.
  Future<void> _loadInitialData() async {
    await Future.wait([
      getLikedUsersList(),
      getSuperLikeByUser(),
      getImagesWithComments(),
    ]);
  }

  /// Fetches the list of users who liked the current user.
  Future<void> getLikedUsersList() async {
    await _fetchData(
      onFetch: MatchesRepository().getLikedByUsers,
      onSuccess: (value) => likedByUsers.value = value,
      errorMessage: 'Error loading liked users',
    );
  }

  /// Fetches the list of users who gave a super like to the current user.
  Future<void> getSuperLikeByUser() async {
    await _fetchData(
      onFetch: MatchesRepository().superLikeByUser,
      onSuccess: (value) => superLikeByUsers.value = value,
      errorMessage: 'Error loading super likes',
    );
  }

  /// Fetches images with comments for the current user.
  ///
  Future<void> getImagesWithComments() async {
    print('getImagesWithComments))))))))0');
    await _fetchData(
      onFetch: MatchesRepository().fetchImagesWithComments,
      onSuccess: (value) => imagesWithComments.value = value,
      errorMessage: 'Error loading images with comments',
    );
  }

  /// Updates the isSeen status for a specific image and navigates to the comment details screen.
  Future<void> updateIsSeenForImage(String imageId) async {
    await getImagesWithComments();
    await _fetchData(
      onFetch: () => MatchesRepository().updateIsSeenForImage(imageId),
      onSuccess: (_) {
        // final imageComment = imagesWithComments.firstWhere((element) => element.imageId == imageId);
        // Get.toNamed(
        //   Routes.COMMENT_DETAIL_SCREEN,
        //   arguments: imageComment, // Pass the ImageCommentModel as an argument
        // );
      },
      errorMessage: 'Error updating seen status',
    );
  }

  /// Tab handling and loading relevant data when a tab is selected.
  void onItemTapped(int index) {
    selectedIndex.value = index;
    _loadTabData(index);
  }

  /// Loads the data based on the selected tab index.
  Future _loadTabData(int index) async {
    switch (index) {
      case 0:
        getLikedUsersList();
        break;
      case 1:
        getSuperLikeByUser();
        break;
      case 2:
        getImagesWithComments();
        break;
      default:
        break;
    }
  }

  /// A helper method to handle the common logic for fetching data.
  Future<void> _fetchData<T>({
    required Future<T> Function() onFetch,
    required Function(T) onSuccess,
    required String errorMessage,
  }) async {
    isLoading.value = true;
    try {
      final result = await onFetch();
      onSuccess(result);
    } catch (e) {
      MySnackBar.showToast(message: '$errorMessage: $e');
    } finally {
      isLoading.value = false;
    }
  }
}

// import 'package:ability_amore/app/commanModels/commentModel.dart';
// import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
// import 'package:ability_amore/app/repository/matchesRepository.dart';
// import 'package:ability_amore/app/routes/app_pages.dart';
// import 'package:ability_amore/app/utils/snackBar/mySncakBar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class MatchController extends GetxController with SingleGetTickerProviderMixin {
//   static MatchController get instance => Get.find();
//   RxList<UserModel> likedByUsers = <UserModel>[].obs;
//   RxList<UserModel> superLikeByUsers = <UserModel>[].obs;
//   RxList<ImageCommentModel> imagesWithComments = <ImageCommentModel>[].obs;
//   RxBool isLoading = false.obs;
//
//   Future<void> getLikedUsersList() async {
//     isLoading.value = true;
//     try {
//       MatchesRepository().getLikedByUsers().then((value) {
//         isLoading.value = false;
//         likedByUsers.value = value;
//       }).catchError((e) {
//         MySnackBar.showToast(message: e.toString());
//         isLoading.value = false;
//       });
//     } catch (e) {
//       MySnackBar.showToast(message: e.toString());
//       isLoading.value = false;
//     }
//   }
//
//   Future<void> getSuperLikeByUser() async {
//     isLoading.value = true;
//     try {
//       MatchesRepository().superLikeByUser().then((value) {
//         superLikeByUsers.value = value;
//         isLoading.value = false;
//       }).catchError((e) {
//         MySnackBar.showToast(message: e.toString());
//         isLoading.value = false;
//       });
//     } catch (e) {
//       MySnackBar.showToast(message: e.toString());
//       isLoading.value = false;
//     }
//   }
//
//   Future getImagesWithComments() async {
//     try {
//       MatchesRepository().fetchImagesWithComments().then((value) {
//         imagesWithComments.value = value;
//       }).catchError((e) {
//         MySnackBar.showToast(message: e.toString());
//       });
//     } catch (e) {
//       MySnackBar.showToast(message: e.toString());
//     }
//   }
//
//   Future<void> updateIsSeenForImage(String imageId) async {
//     try {
//       MatchesRepository().updateIsSeenForImage(imageId).then((value) {
//         Get.toNamed(Routes.COMMENT_DETAIL_SCREEN);
//       }).catchError((e) {
//         MySnackBar.showToast();
//       });
//     } catch (e) {
//       MySnackBar.showToast();
//     }
//   }
//
//   late TabController tabController;
//   var selectedIndex = 0.obs;
//
//   void onItemTapped(int index) {
//     selectedIndex.value = index;
//     getSuperLikeByUser();
//     getLikedUsersList();
//     getImagesWithComments();
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     getLikedUsersList();
//     getSuperLikeByUser();
//     tabController = TabController(length: 3, vsync: this);
//   }
//
//   @override
//   void onClose() {
//     tabController.dispose();
//     super.onClose();
//   }
// }
