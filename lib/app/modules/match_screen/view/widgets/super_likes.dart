import 'package:flutter/material.dart';

import '../../../../utils/constants/list.dart';
import '../../../home/views/widgets/user_card.dart';
class SuperLikes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.71,
      ),
      itemCount: CommonList.superLikesUsers.length,
      itemBuilder: (context, index) {
        final user = CommonList.superLikesUsers[index];
        return UserCard( user: user);
      },
    );
  }
}