import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../theme/theme.dart';

class UserCard extends StatelessWidget {
  const UserCard({
    super.key,
    required this.user,
  });
  final UserModel user;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.05),
          ),
          child: Container(
            height: height * 0.3,
            width: width*0.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(width * 0.05),
              image: DecorationImage(
                image: NetworkImage(user.profilePhotoUrls[0]),
                fit: BoxFit.fill,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.05),
              child: CachedNetworkImage(
                imageUrl: user.profilePhotoUrls[0],
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    color: Colors.grey[300],
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.error,
                  size: width * 0.5,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.02, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.005,horizontal: width*0.01),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name!,
                      style: theme.textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: height * 0.002),
                    Text(
                      user.location,
                      style: theme.textTheme.labelMedium!
                          .copyWith(color: Colors.white),
                    ),
                    SizedBox(height: height * 0.002),
                    Text(
                      '15 Km',
                      style: theme.textTheme.labelMedium!
                          .copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
