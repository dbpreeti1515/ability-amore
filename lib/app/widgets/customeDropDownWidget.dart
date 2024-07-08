import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';

class CustomDropdownModel {
  final IconData? icon;
  final String text;

  CustomDropdownModel({
    this.icon,
    required this.text,
  });
}

class CustomeDropDownWidget extends StatefulWidget {
  final List<CustomDropdownModel> list;
  final Function(String, IconData?) onSelected;
  final String hint;
  final IconData? downIcon;

  const CustomeDropDownWidget(
      {super.key,
      this.downIcon,
      required this.list,
      required this.onSelected,
      required this.hint});

  @override
  State<CustomeDropDownWidget> createState() => _CustomeDropDownWidgetState();
}

class _CustomeDropDownWidgetState extends State<CustomeDropDownWidget> {
  String selectedOption = 'Select';
  IconData? selectedIcon;
  bool isDropDownOpen = false;
  bool isGrey = false;

  @override
  void initState() {
    super.initState();
    selectedOption = widget.hint;
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              isDropDownOpen = !isDropDownOpen;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            width: width,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(
                bottom: BorderSide(
                  color: AppColor.appColorPink,
                  width: 1.1,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 0,
                  blurRadius: 1,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (selectedIcon != null)
                      Padding(
                        padding: EdgeInsets.only(right: width * 0.025),
                        child: Icon(
                          selectedIcon,
                          size: width * 0.055,
                        ),
                      ),
                    MySubHeadingText(
                      text: selectedOption,
                      color: isGrey ? Colors.black : Colors.grey,
                      fontSize: width * 0.035,
                    ),
                  ],
                ),
                Icon(
                  widget.downIcon == null
                      ? Icons.keyboard_arrow_down_outlined
                      : widget.downIcon!,
                  color: Colors.black,
                  size: width * 0.06,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: height * 0.005),
        if (isDropDownOpen)
          Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: const Offset(0, 6), // changes position of shadow
                ),
              ],
            ),
            child: ListView(
                primary: true,
                shrinkWrap: true,
                children: widget.list
                    .map((e) => InkWell(
                          onTap: () {
                            setState(() {
                              selectedOption = e.text;
                              selectedIcon = e.icon;
                              isDropDownOpen = false;
                              isGrey = true;
                            });
                            widget.onSelected(e.text, e.icon);
                          },
                          child: Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: width * 0.03),
                                child: Row(
                                  children: [
                                    e.icon != null
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                right: width * 0.025),
                                            child: Icon(
                                              e.icon!,
                                              size: width * 0.055,
                                            ),
                                          )
                                        : Container(),
                                    MySubHeadingText(
                                      text: e.text,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                              )),
                        ))
                    .toList()),
          )
      ],
    );
  }
}

class CustomeDropDownForHeightWidget extends StatefulWidget {
  final List<CustomDropdownModel> list;
  final Function(String, IconData?) onSelected;
  final String hint;
  final IconData? downIcon;

  const CustomeDropDownForHeightWidget(
      {super.key,
      this.downIcon,
      required this.list,
      required this.onSelected,
      required this.hint});

  @override
  State<CustomeDropDownForHeightWidget> createState() =>
      _CustomeDropDownForHeightWidgetState();
}

class _CustomeDropDownForHeightWidgetState
    extends State<CustomeDropDownForHeightWidget> {
  String selectedOption = 'Select';
  IconData? selectedIcon;
  bool isDropDownOpen = false;
  bool isGrey = false;

  @override
  void initState() {
    super.initState();
    selectedOption = widget.hint;
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              isDropDownOpen = !isDropDownOpen;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            width: width,
            decoration: BoxDecoration(
                // color: Colors.red,
                ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (selectedIcon != null)
                      Padding(
                        padding: EdgeInsets.only(right: width * 0.025),
                        child: Icon(
                          selectedIcon,
                          size: width * 0.055,
                        ),
                      ),
                    MySubHeadingText(
                      text: selectedOption,
                      color: isGrey ? Colors.black : Colors.black,
                      fontSize: width * 0.04,
                    ),
                  ],
                ),
                Icon(
                  widget.downIcon == null
                      ? Icons.keyboard_arrow_down_outlined
                      : widget.downIcon!,
                  color: Colors.black,
                  size: width * 0.06,
                ),
              ],
            ),
          ),
        ),
        // SizedBox(height: height * 0.005),
        if (isDropDownOpen)
          Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: const Offset(0, 6), // changes position of shadow
                ),
              ],
            ),
            child: ListView(
                primary: true,
                shrinkWrap: true,
                children: widget.list
                    .map((e) => InkWell(
                          onTap: () {
                            setState(() {
                              selectedOption = e.text;
                              selectedIcon = e.icon;
                              isDropDownOpen = false;
                              isGrey = true;
                            });
                            widget.onSelected(e.text, e.icon);
                          },
                          child: Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: width * 0.03),
                                child: Row(
                                  children: [
                                    e.icon != null
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                right: width * 0.025),
                                            child: Icon(
                                              e.icon!,
                                              size: width * 0.055,
                                            ),
                                          )
                                        : Container(),
                                    MySubHeadingText(
                                      text: e.text,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                              )),
                        ))
                    .toList()),
          )
      ],
    );
  }
}
// import 'package:ability_amore/app/utils/constants/application_colors.dart';
// import 'package:ability_amore/app/utils/customeText/myText.dart';
// import 'package:flutter/material.dart';
//
// class CustomDropdownModel {
//   final Icon? icon;
//   final String text;
//
//   CustomDropdownModel({this.icon, required this.text});
// }
//
// class CustomeDropDownWidget extends StatefulWidget {
//   final List<CustomDropdownModel> list;
//
//   const CustomeDropDownWidget({super.key, required this.list});
//
//   @override
//   State<CustomeDropDownWidget> createState() => _CustomeDropDownWidgetState();
// }
//
// class _CustomeDropDownWidgetState extends State<CustomeDropDownWidget> {
//   // // List<String> genderList = [
//   // //   'Women',
//   // //   'Male',
//   // //   'Non-Binary',
//   // // ];
//   // // List<CustomDropdownModel> data = [
//   // //   CustomDropdownModel( text: "",),
//   // // ];
//   // List<Map<String, dynamic>> genderList = [
//   //   {'icon': Icons.female, 'text': 'Women'},
//   //   {'icon': Icons.male, 'text': 'Male'},
//   //   {'icon': Icons.transgender, 'text': 'Non-Binary'},
//   // ];
//   String selectedOption = 'Gender';
//   Icon? selectedIcon;
//
//   bool isDropDownOpen = false;
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.sizeOf(context).width;
//     var height = MediaQuery.sizeOf(context).height;
//
//     return Column(
//       children: [
//         InkWell(
//           onTap: () {
//             setState(() {
//               isDropDownOpen = !isDropDownOpen;
//             });
//           },
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//             width: width,
//             height: 50,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: const Border(
//                 bottom: BorderSide(
//                   color: AppColor.appColorPink,
//                   width: 1.1,
//                 ),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 0,
//                   blurRadius: 1,
//                   offset: const Offset(0, 3), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     if (selectedIcon != null) selectedIcon!,
//                     MySubHeadingText(
//                       text: selectedOption,
//                       color: Colors.black,
//                     ),
//                   ],
//                 ),
//                 const Icon(
//                   Icons.keyboard_arrow_down_outlined,
//                   color: Colors.black,
//                 ),
//               ],
//             ),
//           ),
//         ),
//         SizedBox(height: height * 0.005),
//         if (isDropDownOpen)
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 1,
//                   blurRadius: 1,
//                   offset: const Offset(0, 6), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: ListView(
//                 primary: true,
//                 shrinkWrap: true,
//                 children: widget.list
//                     .map((e) => InkWell(
//                           onTap: () {
//                             setState(() {
//                               selectedOption = e.text;
//                               if (e.icon != null) selectedIcon = e.icon!;
//                               isDropDownOpen = false;
//                             });
//                           },
//                           child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: width * 0.03),
//                                 child: Row(
//                                   children: [
//                                     e.icon != null ? e.icon! : Container(),
//                                     MySubHeadingText(
//                                       text: e.text,
//                                       color: Colors.black,
//                                     ),
//                                   ],
//                                 ),
//                               )),
//                         ))
//                     .toList()),
//           )
//       ],
//     );
//   }
// }
