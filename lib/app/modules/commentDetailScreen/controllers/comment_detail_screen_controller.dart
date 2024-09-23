import 'package:ability_amore/app/commanModels/commentModel.dart';
import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:ability_amore/app/repository/userRepository.dart';
import 'package:get/get.dart';

class CommentDetailScreenController extends GetxController {
  late ImageCommentModel imageComment;


  final userRepository = UserRepository(); // Assume you have a repository for user data

  // Map to store the fetched user information for each comment
  var usersMap = <String, UserModel>{}.obs;

  // Fetch user information by their ID and store it in the map
  Future<void> fetchUserInfo(String userId) async {
    if (!usersMap.containsKey(userId)) {
      UserModel? user = await userRepository.getUserById(userId);
      if (user != null) {
        usersMap[userId] = user; // Store the user in the map, including profilePhotoUrls
      }
    }
  }
  @override
  void onInit() {
    super.onInit();
    // Retrieve the ImageCommentModel from the arguments
    if (Get.arguments != null && Get.arguments is ImageCommentModel) {
      imageComment = Get.arguments as ImageCommentModel;
    } else {
      print('No image data found');
    }
  }
}
