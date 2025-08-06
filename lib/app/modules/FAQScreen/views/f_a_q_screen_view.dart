import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/f_a_q_screen_controller.dart';

class FAQScreenView extends GetView<FAQScreenController> {
  const FAQScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery
        .of(context)
        .size
        .height;
    final width = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
        centerTitle: true,
        title: Text(
          'FAQ',
          style: TextStyle(
              fontSize: width * 0.045, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Obx(() {
          if (controller.faqs.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: controller.faqs.length,
            itemBuilder: (context, index) {
              final faq = controller.faqs[index];
              return FAQContainer(width, height, index, faq);
            },
          );
        }),
      ),
    );
  }

  Widget FAQContainer(double width, double height, int index,
      Map<String, dynamic> faq) {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.01, vertical: height * 0.01),
        child: Column(
          children: [
            Container(
              height: height * 0.06,
              width: width,
              child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: width * 0.02),
                        child: SizedBox(
                          width: width * 0.72,
                          child: Text(
                            faq['question'] ?? 'No question available',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.038,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                          onPressed: () {
                            controller.toggleTile(index);
                          },
                          icon: controller.expandedTile[index]
                              ? Icon(Icons.keyboard_arrow_up)
                              : Icon(Icons.keyboard_arrow_down)),
                    ],
                  )),
              decoration: BoxDecoration(
                  color: Colors.pink.withOpacity(0.05),
                  border: Border(
                      bottom: BorderSide(
                          color: Colors.pinkAccent,
                          width: width * 0.005))),
            ),
            controller.expandedTile[index]
                ? Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.03, vertical: height * 0.01),
              child: SizedBox(
                width: width,
                child: Text(
                  faq['answer'] ?? 'No answer available',
                  style: TextStyle(
                    fontSize: width * 0.034,
                  ),
                ),
              ),
            )
                : SizedBox()
          ],
        ),
      );
    });
  }
}

// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/f_a_q_screen_controller.dart';
// class FAQScreenView extends GetView<FAQScreenController> {
//   const FAQScreenView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(
//             Icons.arrow_back_ios_new_outlined,
//             size: width * 0.05,
//           ),
//         ),
//         centerTitle: true,
//         title: Text(
//           'FAQ',
//           style:
//               TextStyle(fontSize: width * 0.045, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: ListView.builder(
//           itemCount: controller.expandedTile.length,
//           itemBuilder: (context, index) {
//             return Obx(() => FAQContainer(width, height, index)
//                 //     ExpansionTile(
//                 //   title: Text(
//                 //     "Lorem ipsum dolor sit amet consectetur.",
//                 //     style: TextStyle(
//                 //       fontWeight: FontWeight.bold,
//                 //       fontSize: height * 0.025,
//                 //     ),
//                 //   ),
//                 //   trailing: Icon(
//                 //     controller.expandedTile[index]
//                 //         ? Icons.arrow_drop_up
//                 //         : Icons.arrow_drop_down,
//                 //     color: Colors.pink,
//                 //   ),
//                 //   onExpansionChanged: (bool expanded) {
//                 //     controller.toggleTile(index);
//                 //   },
//                 //   children: [
//                 //     Padding(
//                 //       padding: EdgeInsets.all(width * 0.03),
//                 //       child: Text(
//                 //         "Detailed answer goes here...",
//                 //         style: TextStyle(
//                 //           fontSize: height * 0.02,
//                 //         ),
//                 //       ),
//                 //     )
//                 //   ],
//                 //
//                 // )
//                 );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget FAQContainer(double width, double height, int index) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//           horizontal: width * 0.01, vertical: height * 0.01),
//       child: Column(
//         children: [
//           Container(
//             height: height * 0.06,
//             width: width,
//             child: Center(
//                 child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(left: width * 0.02),
//                   child: SizedBox(
//                     width: width * 0.72,
//                     child: MySubHeadingText(
//                       text: 'Lorem ipsum dolor sit amet consectetur.',
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600,
//                       fontSize: width * 0.038,
//                       maxLines: 500,
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                     onPressed: () {
//                       controller.toggleTile(index);
//                     },
//                     icon: controller.expandedTile.value[index]
//                         ? Icon(Icons.keyboard_arrow_up)
//                         : Icon(Icons.keyboard_arrow_down))
//               ],
//             )),
//             decoration: BoxDecoration(
//                 color: AppColor.appColorPink.withOpacity(0.05),
//                 border: Border(
//                     bottom: BorderSide(
//                         color: AppColor.appColorDartPink,
//                         width: width * 0.005))),
//           ),
//           controller.expandedTile.value[index]
//               ? Padding(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: width * 0.03, vertical: height * 0.01),
//                   child: SizedBox(
//                     width: width,
//                     child: MySubHeadingText(
//                       text:
//                           'Stang collects user data, including personal information, to provide and improve our services.',
//                       color: Colors.black,
//                       textAlign: TextAlign.start,
//                       fontSize: width * 0.034,
//                       maxLines: 500,
//                     ),
//                   ),
//                 )
//               : SizedBox()
//         ],
//       ),
//     );
//   }
// }
