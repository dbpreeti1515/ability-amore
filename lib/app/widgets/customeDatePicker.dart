import 'package:ability_amore/app/utils/constants/application_colors.dart';
import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:flutter/material.dart';

class CustomDatePicker extends StatelessWidget {
  final String hintText;
  final ValueChanged<DateTime> onDateChanged;
  final double iconSize;

  CustomDatePicker({
    Key? key,
    required this.hintText,
    required this.onDateChanged,
    this.iconSize = 24.0, // default size for the icon
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: ()async{

        // Calculate the minimum allowed date as 10 years ago from today
        DateTime tenYearsAgo =
        DateTime.now().subtract(const Duration(days: 365 * 10));

        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: tenYearsAgo, // Set initial date as 10 years ago
          firstDate: DateTime(1900),
          lastDate: tenYearsAgo, // Set lastDate as 10 years ago
        );

        if (pickedDate != null) {
          onDateChanged(pickedDate);
        }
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
            MySubHeadingText(
              text: hintText,
              color: hintText == "Birthday" ? Colors.grey : Colors.black,
              fontSize: width * 0.035,
              fontWeight: FontWeight.w500,
            ),

            Icon(
              Icons.calendar_today_outlined,
              size: iconSize,
            ),
            // IconButton(
            //   onPressed: () async {
            //     // Calculate the minimum allowed date as 10 years ago from today
            //     DateTime tenYearsAgo =
            //         DateTime.now().subtract(const Duration(days: 365 * 10));
            //
            //     DateTime? pickedDate = await showDatePicker(
            //       context: context,
            //       initialDate: tenYearsAgo, // Set initial date as 10 years ago
            //       firstDate: DateTime(1900),
            //       lastDate: tenYearsAgo, // Set lastDate as 10 years ago
            //     );
            //
            //     if (pickedDate != null) {
            //       onDateChanged(pickedDate);
            //     }
            //   },
            //   icon: Icon(
            //     Icons.calendar_today_outlined,
            //     size: iconSize,
            //   ),
            // ),

            // IconButton(
            //   onPressed: () async {
            //     DateTime? pickedDate = await showDatePicker(
            //       context: context,
            //       initialDate: DateTime.now(),
            //       firstDate: DateTime(1900),
            //       lastDate: DateTime.now(),
            //     );
            //     if (pickedDate != null) {
            //       // controller.text = _formatDate(pickedDate); // Update the text in TextField
            //       onDateChanged(pickedDate); // Callback to parent to handle state
            //     }
            //   },
            //   icon: Icon(
            //     Icons.calendar_today_outlined,
            //     size: iconSize,
            //   ),
            // ),
            // Row(
            //   children: [
            //     if (selectedIcon != null)
            //       Padding(
            //         padding: EdgeInsets.only(right: width * 0.025),
            //         child: Icon(
            //           selectedIcon,
            //           size: width * 0.055,
            //         ),
            //       ),
            //     MySubHeadingText(
            //       text: selectedOption,
            //       color: isGrey ? Colors.black : Colors.grey,
            //       fontSize: width * 0.035,
            //     ),
            //   ],
            // ),
            // Icon(
            //   widget.downIcon == null
            //       ? Icons.keyboard_arrow_down_outlined
            //       : widget.downIcon!,
            //   color: Colors.black,
            //   size: width * 0.06,
            // ),
          ],
        ),
      ),
    );

    //   MyTextFeild(
    //   hintText: hintText,
    //   keyboardType: TextInputType.datetime,
    //   controller: controller,
    //   suffix: IconButton(
    //     onPressed: () async {
    //       DateTime? pickedDate = await showDatePicker(
    //         context: context,
    //         initialDate: DateTime.now(),
    //         firstDate: DateTime(1900),
    //         lastDate: DateTime.now(),
    //       );
    //       if (pickedDate != null) {
    //         controller.text = _formatDate(pickedDate); // Update the text in TextField
    //         onDateChanged(pickedDate); // Callback to parent to handle state
    //       }
    //     },
    //     icon: Icon(
    //       Icons.calendar_today_outlined,
    //       size: iconSize,
    //     ),
    //   ),
    // );
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }
}
