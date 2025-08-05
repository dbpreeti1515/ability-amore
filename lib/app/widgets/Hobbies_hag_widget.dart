import 'package:ability_amore/app/commanModels/hobbiesModel.dart';
import 'package:ability_amore/app/utils/customeButtons/customeElevatedButton.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:ability_amore/app/widgets/commonTagWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HobbiesTagsWidget extends StatelessWidget {

  final RxList<Hobby> hobbies; // The list of hobbies (as a reactive list)
  final RxList<Hobby>
      selectedHobbies; // The selected hobbies (as a reactive list)
  final double horizontalPadding; // To adjust padding if needed
  final Function()
      onNextPressed; // The action when the 'Next' button is pressed


  const HobbiesTagsWidget({super.key,
    required this.hobbies,
    required this.selectedHobbies,
    required this.onNextPressed, // Adding the onNextPressed callback
    this.horizontalPadding = 0.2,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
print("__________");

    print(selectedHobbies.length);
    // print(selectedHobbies.value[0].id.contains(hobbies[0]));
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        shadowColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            size: width * 0.05,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: width * 0.9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const MyHeadingText(text: 'Hobbies & Interests'),
                SizedBox(height: height * 0.015),
                MySubHeadingText(
                  text:
                      "Let's connect over shared interests – tell us what you're passionate about.",
                  color: Colors.black,
                  fontSize: width * 0.038,
                ),

                SizedBox(height: height * 0.03),
                Obx(
                  () => Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.center,
                    children: [
                      // Use the reactive hobbies list to build the UI
                      ...List.generate(
                        hobbies.length,
                        (index) => GestureDetector(
                          onTap: () => _changeSelectedItems(selectedHobbies, hobbies[index]),
                          child: CommonTagWidget(
                            image: hobbies[index].url,
                            // Accessing image URL from Hobby model
                            text: hobbies[index].hobbiesName,
                            // Accessing hobby name from Hobby model
                            isSelected: selectedHobbies.contains(hobbies[index]),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.01),
                CustomButton(
                  text: 'Next',
                  onPressed: onNextPressed, // Use the passed function here
                  horizontalPadding: width * horizontalPadding,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  // Method to handle selecting/deselecting items
  void _changeSelectedItems(
      RxList<Hobby> selectedItems,
      Hobby item,
      ) {
    if (selectedItems.any((hobby) => hobby.id == item.id)) {
      selectedItems.removeWhere((hobby) => hobby.id == item.id);
    } else {
      selectedItems.add(item);
    }
  }

  // void _changeSelectedItems(
  //   RxList<Hobby> selectedItems,
  //   Hobby item,
  // ) {
  //   if (selectedItems.contains(item)) {
  //     selectedItems.remove(item);
  //   } else {
  //     selectedItems.add(item);
  //   }
  // }
}
