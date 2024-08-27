import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/commanAppBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subscription_screen_controller.dart';

class SubscriptionScreenView extends GetView<SubscriptionScreenController> {
  const SubscriptionScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CommonAppBar(
        title: 'Subscription',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Center(child: MyHeadingText(text: 'Subscription')),
              SizedBox(height: height * 0.01),
              MySubHeadingText(
                text:
                    'Explore our subscription plans and unlock exclusive features designed to help you make meaningful connections.',
                color: Colors.black,
                fontSize: width * 0.038,
              ),
              SizedBox(height: height * 0.03),
              SubscriptionPlanCard(
                title: 'Basic Plan',
                price: 'Free',
                bgImage: 'assets/svg/images/Basic.png',
                features: [
                  'Access to advanced search filters',
                  'Unlimited messaging',
                  'Enhanced profile visibility with occasional boosts',
                  'Advanced match preferences',
                  'Personalized virtual gift sending',
                  'Audio and video calls'
                ],
                isFree: true,
              ),
              SubscriptionPlanCard(
                title: 'Standard Plan',
                price: 'AU\$29.95',
                bgImage: 'assets/svg/images/Startard.png',
                features: [
                  'Access to advanced search filters',
                  'Unlimited messaging',
                  'Enhanced profile visibility with occasional boosts',
                  'Advanced match preferences',
                  'Personalized virtual gift sending',
                  'Audio and video calls'
                ],
              ),
              SubscriptionPlanCard(
                title: 'Premium Plan',
                price: 'AU\$39.95',
                bgImage: 'assets/svg/images/Premium.png',
                features: [   'Access to advanced search filters',
                  'Unlimited messaging',
                  'Enhanced profile visibility with occasional boosts',
                  'Advanced match preferences',
                  'Personalized virtual gift sending',
                  'Audio and video calls'],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SubscriptionPlanCard extends StatefulWidget {
  final String title;
  final String price;
  final List<String> features;
  final bool isFree;
  final String bgImage;

  SubscriptionPlanCard({
    required this.title,
    required this.price,
    required this.features,
    required this.bgImage,
    this.isFree = false,
  });

  @override
  _SubscriptionPlanCardState createState() => _SubscriptionPlanCardState();
}

class _SubscriptionPlanCardState extends State<SubscriptionPlanCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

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
                offset: Offset(5, 4)
              )
            ],
            borderRadius: BorderRadius.circular(width * 0.03),
            image: DecorationImage(
              image: AssetImage(widget.bgImage),
              fit: BoxFit.fill,

              // Adjusting the fit to contain
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal:  width * 0.03,vertical: height*0.007),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MySubHeadingText(
                      text: widget.title,
                      color: Colors.black,
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                    Row(
                      children: [
                        MySubHeadingText(
                          text: widget.price,
                          color: Colors.black,
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w600,
                        ),
                        IconButton(
                          icon: Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: Colors.black,
                            size: width * 0.05,
                          ),
                          onPressed: () {
                            setState(() {
                              isExpanded = !isExpanded;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  SizedBox(height: 10),
                  for (var feature in widget.features)
                    Row(
                      children: [
                        Icon(Icons.check,
                            color: Colors.black, size: width * 0.05),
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
                    ),
                  SizedBox(height: 10),
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(width * 0.025),
                          border: Border.all(
                              color: Colors.pink, width: width * 0.005),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: width * 0.3, vertical: width * 0.02),
                          child: MySubHeadingText(
                            text: !widget.isFree?'Buy Now':'Active Plan',
                            color: Colors.pink,
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w700,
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
  }
}
