import 'package:ability_amore/app/commanModels/userModel.dart';
import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/commanAppBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subscription_screen_controller.dart';

class SubscriptionScreenView extends GetView<SubscriptionScreenController> {
  const SubscriptionScreenView({super.key});

  SubscriptionPlan _mapTypeToEnum(String type) {
    // print(")))");
    // print(type);
    // print("@@@@");
    switch (type.toLowerCase()) {
      case 'basic':
        return SubscriptionPlan.Basic;
      case 'gold':
        return SubscriptionPlan.Gold;
      case 'platinum':
        return SubscriptionPlan.Platinum;
      default:
        return SubscriptionPlan.Basic;
    }
  }

  List<Color> _getGradientByType(String type) {
    switch (type.toLowerCase()) {
      case 'basic':
        return [AppColor.subCard1Light, AppColor.subCard1Dark];
      case 'gold':
        return [AppColor.subCard2Light, AppColor.subCard2Dark];
      case 'platinum':
        return [AppColor.subCard3Light, AppColor.subCard3Dark];
      default:
        return [Colors.grey.shade200, Colors.grey.shade400];
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        SafeArea(
          top: false,
          child: Scaffold(
            appBar: CommonAppBar(
              title: 'Subscription',
            ),
            body: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return Container(
                        color: AppColor.white,
                          height: height*0.75,
                          child: const Center(child: CircularProgressIndicator()));
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.02),
                        const Center(child: MyHeadingText(text: 'Subscription')),
                        SizedBox(height: height * 0.01),
                        MySubHeadingText(
                          text:
                              'Explore our subscription plans and unlock exclusive features designed to help you make meaningful connections.',
                          color: Colors.black,
                          fontSize: width * 0.038,
                        ),
                        SizedBox(height: height * 0.03),

                        // ✅ Loop through fetched plans
                        ...controller.subscriptions.map((sub) {
                          return SubscriptionPlanCard(
                            title: sub.type,
                            price: "AU\$${sub.price}",
                            features: List<String>.from(sub.description),
                            planType: _mapTypeToEnum(sub.type),
                            myCurrentPlan:
                                controller.userData.value?.subscriptionPlan ??
                                    SubscriptionPlan.Basic,

                            // isFree:true,
                            isFree: sub.price == "0" ||
                                sub.type.toLowerCase() == "basic",
                            onTap: () {
                              print("#@###@");
                              // if (sub.price == "0" || sub.type.toLowerCase() == "basic") {
                              //   controller.updateUserSubscription(plan: _mapTypeToEnum(sub.type));
                              // } else {


                              print("&&&&");
                              final plan = _mapTypeToEnum(sub.type);
                              final price = double.tryParse(sub.price) ?? 0;

                              controller.handlePayment(context, price.toString(), "AUD", sub.id, plan);
                              // controller.makeSquarePayment(
                              //     amount: price,
                              //     currency: "AUD",
                              //     context: context,
                              //     plan: plan,
                              //
                              // );
                              // // controller.startCardPayment(plan: plan, amount: price);
                              // }
                            },

                            // onTap: () {
                            //   controller.updateUserSubscription(
                            //       plan: _mapTypeToEnum(sub.type));
                            // },
                            gradient: _getGradientByType(sub.type),
                          );
                        }).toList(),
                      ],
                    );
                  })

                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   children: [
                  //     SizedBox(height: height * 0.02),
                  //     const Center(child: MyHeadingText(text: 'Subscription')),
                  //     SizedBox(height: height * 0.01),
                  //     MySubHeadingText(
                  //       text: 'Explore our subscription plans and unlock exclusive features designed to help you make meaningful connections.',
                  //       color: Colors.black,
                  //       fontSize: width * 0.038,
                  //     ),
                  //     SizedBox(height: height * 0.03),
                  //     SubscriptionPlanCard(
                  //       title: 'Basic Plan',
                  //       price: 'Free',
                  //       // bgImage: 'assets/svg/images/Basic.png',
                  //       features: const [
                  //         'Access to advanced search filters',
                  //         'Unlimited messaging',
                  //         'Enhanced profile visibility with occasional boosts',
                  //         'Advanced match preferences',
                  //         'Personalized virtual gift sending',
                  //         'Audio and video calls'
                  //       ],
                  //       planType: SubscriptionPlan.Basic,
                  //
                  //       isFree: true,
                  //       gradient: const [
                  //         AppColor.subCard1Light,
                  //         AppColor.subCard1Dark,
                  //       ],
                  //     ),
                  //     SubscriptionPlanCard(
                  //       title: 'Gold Plan',
                  //       price: 'AU\$29.95',
                  //       // bgImage: 'assets/svg/images/Startard.png',
                  //       features: const [
                  //         'Access to advanced search filters',
                  //         'Unlimited messaging',
                  //         'Enhanced profile visibility with occasional boosts',
                  //         'Advanced match preferences',
                  //         'Personalized virtual gift sending',
                  //         'Audio and video calls'
                  //       ],
                  //       planType: SubscriptionPlan.Gold,
                  //       onTap: () {
                  //         controller.updateUserSubscription(
                  //             plan: SubscriptionPlan.Gold);
                  //       },
                  //       gradient: const [
                  //         AppColor.subCard2Light,
                  //         AppColor.subCard2Dark,
                  //       ],
                  //     ),
                  //     SubscriptionPlanCard(
                  //       title: 'Premium Plan',
                  //       price: 'AU\$39.95',
                  //       // bgImage: 'assets/svg/images/Premium.png',
                  //       features: const [
                  //         'Access to advanced search filters',
                  //         'Unlimited messaging',
                  //         'Enhanced profile visibility with occasional boosts',
                  //         'Advanced match preferences',
                  //         'Personalized virtual gift sending',
                  //         'Audio and video calls'
                  //       ],
                  //       planType: SubscriptionPlan.Platinum,
                  //
                  //       onTap: () {
                  //         controller.updateUserSubscription(
                  //             plan: SubscriptionPlan.Platinum);
                  //       },
                  //       gradient: const [
                  //         AppColor.subCard3Light,
                  //         AppColor.subCard3Dark,
                  //       ],
                  //     ),
                  //   ],
                  // ),
                  ),
            ),
          ),
        ),
        Obx(() => controller.isSubscriptionLoading.value
            ? Container(
          width: width,
          height: height,
          color: Colors.black.withOpacity(0.5),
          child: Center(
            child: CircularProgressIndicator(
              color: AppColor.appColorDartPink,
              strokeWidth: width * 0.0025,
            ),
          ),
        )
            : const SizedBox()),
      ],
    );
  }
}

class SubscriptionPlanCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;
  final bool isFree;
  List<Color> gradient;
  final void Function()? onTap;
  SubscriptionPlan planType;
  SubscriptionPlan myCurrentPlan;

  SubscriptionPlanCard({
    required this.title,
    required this.price,
    required this.features,
    required this.gradient,
    required this.planType,
    required this.myCurrentPlan,
    this.onTap,
    this.isFree = false,
  });

  SubscriptionScreenController controller =
      Get.put(SubscriptionScreenController());

  @override
  Widget build(BuildContext context) {
    // Use Obx to observe the user's subscription plan reactively
    return Obx(() {
      // Get current user's subscription plan from the controller
      SubscriptionPlan? subscriptionPlan =
          controller.userData.value?.subscriptionPlan;

      bool selectedPlan = subscriptionPlan == planType;
      // print(subscriptionPlan);
      // print(selectedPlan);

      double width = MediaQuery.of(context).size.width;
      double height = MediaQuery.of(context).size.height;

      // Determine whether the user can buy the plan based on their current subscription
      bool canBuyPlan = true;

      if (isFree || subscriptionPlan == SubscriptionPlan.Basic) {
        // Don't allow buying if on a Free or Basic plan
        canBuyPlan = planType == SubscriptionPlan.Gold ||
            planType == SubscriptionPlan.Platinum;
      } else if (subscriptionPlan == SubscriptionPlan.Gold) {
        // Allow buying Platinum but not Gold again
        canBuyPlan = planType == SubscriptionPlan.Platinum;
      } else if (subscriptionPlan == SubscriptionPlan.Platinum) {
        // Don't allow buying Platinum or Gold again
        canBuyPlan = false;
      }

      print(subscriptionPlan);
      print(planType);

      print(canBuyPlan);

      return Padding(
        padding: EdgeInsets.symmetric(vertical: width * 0.01),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.03),
          ),
          elevation: 5,
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  spreadRadius: 2,
                  color: Colors.grey.shade400,
                  offset: const Offset(5, 4),
                ),
              ],
              borderRadius: BorderRadius.circular(width * 0.035),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: gradient,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                  left: width * 0.04, right: width * 0.04, top: height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MySubHeadingText(
                        text: price,
                        color: isFree ? Colors.black : Colors.white,
                        fontSize: width * 0.08,
                        fontWeight: FontWeight.w700,
                      ),
                      if (selectedPlan)
                        Container(
                          padding: EdgeInsets.all(width * 0.02),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: isFree
                                    ? AppColor.appColorPink
                                    : Colors.white),
                            borderRadius: BorderRadius.circular(width * .015),
                          ),
                          child: MySubHeadingText(
                            text: 'Activated Plan',
                            color:
                                isFree ? AppColor.appColorPink : Colors.white,
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: height * 0.015),
                  MySubHeadingText(
                    text: title,
                    color: isFree ? Colors.black : Colors.white,
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                  if (true) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(
                          vertical: height * 0.018, horizontal: width * 0.03),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(width * 0.035),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const MySubHeadingText(
                            text: 'Plan Features',
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                          SizedBox(height: height * 0.018),
                          Column(
                            children: features.map((feature) {
                              return Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: height * 0.012,
                                      horizontal: width * 0.015,
                                    ),
                                    decoration: const BoxDecoration(
                                      color: AppColor.subCard1Dark,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check,
                                      color: AppColor.appColorPink,
                                      size: width * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: width * 0.05),
                                  Expanded(
                                    child: MySubHeadingText(
                                      text: feature,
                                      color: Colors.black,
                                      textAlign: TextAlign.start,
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: height * 0.025),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(width * 0.035),
                        ),
                        child: InkWell(
                          onTap: canBuyPlan ? onTap : null,
                          // Condition to allow onTap
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: height * 0.016),
                              child: MySubHeadingText(
                                text: selectedPlan
                                    ? "Activated Plan"
                                    : isFree
                                        ? "Free Plan"
                                        : "Buy Now",
                                color: selectedPlan || !canBuyPlan
                                    ? Colors.grey
                                    : AppColor.appColorPink,
                                fontSize: width * 0.04,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
// class _SubscriptionPlanCardState extends State<SubscriptionPlanCard> {
//   bool isExpanded = false;
//
//   SubscriptionScreenController controller =
//       Get.put(SubscriptionScreenController());
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     SubscriptionPlan?  subscriptionPlan = controller.userData.value?.subscriptionPlan;
//
//
//
//     bool selectedPlan = subscriptionPlan == widget.planType;
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: width * 0.01),
//       child: Card(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(width * 0.03),
//         ),
//         elevation: 5,
//         child: Container(
//           decoration: BoxDecoration(
//               boxShadow: [
//                 BoxShadow(
//                     blurRadius: 10,
//                     spreadRadius: 2,
//                     color: Colors.grey.shade400,
//                     offset: const Offset(5, 4))
//               ],
//               borderRadius: BorderRadius.circular(width * 0.035),
//               gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: widget.gradiend)
//               // image: DecorationImage(
//               //   image: AssetImage(widget.bgImage),
//               //   fit: BoxFit.fill,
//               //
//               //   // Adjusting the fit to contain
//               // ),
//               ),
//           child: Padding(
//             padding: EdgeInsets.only(
//                 left: width * 0.04, right: width * 0.04, top: height * 0.02),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         MySubHeadingText(
//                           text: widget.price,
//                           color: widget.isFree ? Colors.black : Colors.white,
//                           fontSize: width * 0.08,
//                           fontWeight: FontWeight.w700,
//                         ),
//
//                         if(selectedPlan)
//                         Container(
//                           padding: EdgeInsets.all(width * 0.02),
//                           decoration: BoxDecoration(
//                               border: Border.all(color: widget.isFree ? AppColor.appColorPink : Colors.white,),
//                               borderRadius:
//                                   BorderRadius.circular(width * .015)),
//                           child: MySubHeadingText(
//                             text: 'Activated Plan',
//                             color:widget.isFree ? AppColor.appColorPink : Colors.white,
//                             fontSize: width * 0.032,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         )
//                       ],
//                     ),
//                     SizedBox(height: height * 0.015),
//                     MySubHeadingText(
//                       text: widget.title,
//                       color: widget.isFree ? Colors.black : Colors.white,
//                       fontSize: width * 0.04,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ],
//                 ),
//                 if (true) ...[
//                   const SizedBox(height: 10),
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                         vertical: height * 0.018, horizontal: width * 0.03),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       // Add any color or decoration you need
//                       borderRadius: BorderRadius.circular(width * 0.035),
//
//                       // Example of rounded corners
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const MySubHeadingText(
//                           text: 'Plan Features',
//                           color: Colors.black,
//                           fontWeight: FontWeight.w700,
//                         ),
//                         SizedBox(
//                           height: height * 0.018,
//                         ),
//                         Column(
//                           children: widget.features.map((feature) {
//                             return Row(
//                               children: [
//                                 Container(
//                                     padding: EdgeInsets.symmetric(
//                                         vertical: height * 0.012,
//                                         horizontal: width * 0.015),
//                                     decoration: const BoxDecoration(
//                                         color: AppColor.subCard1Dark,
//                                         shape: BoxShape.circle),
//                                     child: Icon(Icons.check,
//                                         color: AppColor.appColorPink,
//                                         size: width * 0.04)),
//                                 SizedBox(width: width * 0.05),
//                                 Expanded(
//                                   child: MySubHeadingText(
//                                     text: feature,
//                                     color: Colors.black,
//                                     textAlign: TextAlign.start,
//                                     fontSize: width * 0.03,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ],
//                             );
//                           }).toList(),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Center(
//                     child: Container(
//                       margin: EdgeInsets.symmetric(
//                         vertical: height * 0.025,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.035),
//                       ),
//
//                       child:
//                       InkWell(
//                         onTap: widget.isFree ? null : selectedPlan ? null:widget.onTap,
//                         child: Center(
//                           child: Padding(
//                             padding:
//                                 EdgeInsets.symmetric(vertical: height * 0.016),
//                             child: MySubHeadingText(
//                               text: selectedPlan? "Activated Plan":  widget.isFree?"Free Plan": "Buy Now",
//                                   // !widget.isFree ? 'Buy Now' : 'Activated Plan',
//                               color: selectedPlan?AppColor.appColorPink:Colors.grey,
//                               fontSize: width * 0.04,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// class SubscriptionPlanCard extends StatefulWidget {
//   final String title;
//   final String price;
//   final List<String> features;
//   final bool isFree;
//   final String bgImage;
//   final void Function()? onTap;
//
//   SubscriptionPlanCard({
//     required this.title,
//     required this.price,
//     required this.features,
//     required this.bgImage,
//     this.onTap,
//     this.isFree = false,
//   });
//
//   @override
//   _SubscriptionPlanCardState createState() => _SubscriptionPlanCardState();
// }
//
// class _SubscriptionPlanCardState extends State<SubscriptionPlanCard> {
//   bool isExpanded = false;
//
//   SubscriptionScreenController controller =
//       Get.put(SubscriptionScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: width * 0.01),
//       child: Card(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(width * 0.03),
//         ),
//         elevation: 5,
//         child: Container(
//           decoration: BoxDecoration(
//             boxShadow: [
//               BoxShadow(
//                   blurRadius: 10,
//                   spreadRadius: 2,
//                   color: Colors.grey.shade400,
//                   offset: const Offset(5, 4))
//             ],
//             borderRadius: BorderRadius.circular(width * 0.03),
//             image: DecorationImage(
//               image: AssetImage(widget.bgImage),
//               fit: BoxFit.fill,
//
//               // Adjusting the fit to contain
//             ),
//           ),
//           child: Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: width * 0.03, vertical: height * 0.007),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     MySubHeadingText(
//                       text: widget.title,
//                       color: Colors.black,
//                       fontSize: width * 0.04,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     Row(
//                       children: [
//                         MySubHeadingText(
//                           text: widget.price,
//                           color: Colors.black,
//                           fontSize: width * 0.038,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         IconButton(
//                           icon: Icon(
//                             isExpanded
//                                 ? Icons.keyboard_arrow_up
//                                 : Icons.keyboard_arrow_down,
//                             color: Colors.black,
//                             size: width * 0.05,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               isExpanded = !isExpanded;
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 if (isExpanded) ...[
//                   const SizedBox(height: 10),
//                   for (var feature in widget.features)
//                     Row(
//                       children: [
//                         Icon(Icons.check,
//                             color: Colors.black, size: width * 0.05),
//                         SizedBox(width: width * 0.05),
//                         Expanded(
//                           child: MySubHeadingText(
//                             text: feature,
//                             color: Colors.black,
//                             textAlign: TextAlign.start,
//                             fontSize: width * 0.03,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   const SizedBox(height: 10),
//                   Center(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(width * 0.025),
//                         border: Border.all(
//                             color: Colors.pink, width: width * 0.005),
//                       ),
//                       child: InkWell(
//                         onTap: widget.isFree ? null : widget.onTap,
//                         child: Center(
//                           child: Padding(
//                             padding:
//                                 EdgeInsets.symmetric(vertical: height * 0.015),
//                             child: MySubHeadingText(
//                               text:
//                                   !widget.isFree ? 'Buy Now' : 'Activated Plan',
//                               color: Colors.pink,
//                               fontSize: width * 0.04,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
