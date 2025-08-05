import 'package:get/get.dart';

import '../controllers/comment_detail_screen_controller.dart';

class CommentDetailScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CommentDetailScreenController>(
      () => CommentDetailScreenController(),
    );
  }
}
