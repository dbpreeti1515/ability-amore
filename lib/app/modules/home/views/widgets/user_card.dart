import 'package:flutter/material.dart';

import '../../../../../theme/theme.dart';
class UserCard extends StatelessWidget {
  const UserCard({
    super.key,

    required this.user,
  });


  final Map<String, String> user;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),

      ),
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.008, vertical: height * 0.005),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),

          image: DecorationImage(
            image: AssetImage(user['image']!),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Expanded(
            //   child: ClipRRect(
            //     borderRadius: BorderRadius.vertical(top: Radius.circular(4.0)),
            //     child: Image.asset(
            //       user['image']!,
            //       fit: BoxFit.cover,
            //       width: double.infinity,
            //     ),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user['name']!,
                    style: theme.textTheme.bodyLarge!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: height * 0.002),
                  Text(
                    user['location']!,
                    style: theme.textTheme.labelMedium!
                        .copyWith(color: Colors.white),
                  ),
                  SizedBox(height: height * 0.002),
                  Text(
                    user['distance']!,
                    style: theme.textTheme.labelMedium!
                        .copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}