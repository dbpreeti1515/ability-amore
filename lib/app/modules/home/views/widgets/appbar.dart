// import 'package:ability_amore/app/modules/home/controllers/home_controller.dart';
// import 'package:flutter/material.dart';
// class AppBarWidget extends StatelessWidget {
//   const AppBarWidget({
//     super.key,
//     required this.width,
//   });
//
//   final double width;
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = HomeController.instance;
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 10,
//       centerTitle: true,
//       title: Text('Profile'),
//       leading: Padding(
//         padding: EdgeInsets.only(
//           left: width * 0.05,
//         ),
//         child: IconButton(
//           icon: Icon(Icons.clear_rounded),
//           onPressed: () {
//             controller.goToFirstPage();
//           },
//         ),
//       ),
//       actions: [
//         Padding(
//           padding: EdgeInsets.only(
//             right: width * 0.03,
//           ),
//           child: IconButton(
//             icon: Icon(Icons.more_vert_outlined),
//             onPressed: () {
//               // Navigator.push(
//               //   context,
//               //   MaterialPageRoute(
//               //     builder: (context) => EditProfilePage(),
//               //   ),
//               // );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
//
//
