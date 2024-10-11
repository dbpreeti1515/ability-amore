import 'package:ability_amore/app/modules/signUpScreen/model/userModel.dart';
import 'package:flutter/material.dart';


class CustomCircularImage extends StatelessWidget {
  final double size;
  final UserModel user;

  const CustomCircularImage(
      {super.key, required this.size, required this.user});

  bool get isImageProvided => user.profilePhotoUrls[0] != null;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isImageProvided ? null : Colors.red,
          image: !isImageProvided
              ? null
              : DecorationImage(image: NetworkImage(user.profilePhotoUrls[0]!))),
      child: isImageProvided
          ? const SizedBox()
          : Center(
              child: Text(user.name.toUpperCase()),
            ),
    );
  }
}
