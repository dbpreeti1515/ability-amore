import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/widgets/commanProfileView/profileImage.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class OtherImage extends StatelessWidget {
  OtherImage(
      {super.key,
      required this.height,
      required this.currentUserData,
      required this.width,
      required this.isAllowComment});

  final double height;
  final UserModel currentUserData;
  final double width;
  final bool isAllowComment;

  final PageController imageController = PageController();
  var imagePage = 0.obs;

  void setCurrentPage(int index) {
    imagePage.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: height * 0.6,
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: imageController,
                  itemCount: currentUserData.introVideoUrl.isNotEmpty
                      ? currentUserData.profilePhotoUrls.length + 1
                      : currentUserData.profilePhotoUrls.length,
                  onPageChanged: (index) {
                    setCurrentPage(index);
                  },
                  itemBuilder: (context, index) {
                    if (index == 0 &&
                        currentUserData.introVideoUrl.isNotEmpty) {
                      return ProfileVideo(
                        videoUrl: currentUserData.introVideoUrl,
                        index: index.toString(),
                        isAllowComment: false,
                      );
                    } else {
                      int ind = currentUserData.introVideoUrl.isNotEmpty
                          ? index - 1
                          : index;
                      return ProfileImage(
                        imagePath: currentUserData.profilePhotoUrls[ind],
                        index: ind.toString(),
                        isAllowComment: isAllowComment,
                      );
                    }

                  },
                ),
              ),
            ],
          ),
        ),
        Align(
            alignment: Alignment.bottomCenter,
            heightFactor: height * 0.01355,
            widthFactor: width * 0.0152,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                      currentUserData.profilePhotoUrls.length, (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4.0),
                      width: imagePage.value == index ? 12.0 : 8.0,
                      height: imagePage.value == index ? 12.0 : 8.0,
                      decoration: BoxDecoration(
                        color: imagePage.value == index
                            ? Colors.white
                            : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    );
                  }),
                );
              }),
            ))
      ],
    );
  }
}
