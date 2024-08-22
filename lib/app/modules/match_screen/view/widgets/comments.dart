import 'package:ability_amore/app/routes/app_pages.dart';
import 'package:ability_amore/app/utils/customImage/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../theme/theme.dart';

class CommentsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return ListView.builder(
      itemCount: 3, // Number of items
      itemBuilder: (context, index) {
        return ListTile(
          onTap: () {
            Get.toNamed(Routes.COMMENT_DETAIL_SCREEN);
          },
          contentPadding: EdgeInsets.symmetric(
            horizontal: width * 0.02,
          ),
          leading: Container(
            height: width * 0.09,
            width: width * 0.07,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width*0.05),
                image: const DecorationImage(
                    image: AssetImage('assets/images/commentUser.png'),
                    fit: BoxFit.cover // Replace with your image path
                    )),
          ),
          title: Text(
            'You have a new comment on your photo!',
            style: theme.textTheme.bodyMedium,
          ),
          subtitle: Text(
            'Check it out to see what they said.',
            style: theme.textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('09:41',
                  style: theme.textTheme.labelMedium!
                      .copyWith(color: Colors.black54)),
              Container(
                padding: EdgeInsets.only(
                    top: height * 0.002,
                    right: width * 0.001,
                    left: width * 0.001),
                height: height * 0.025,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/images/Chat.png'),
                        fit: BoxFit.cover)),
                child: Text(
                  'new',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall!.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
