import 'package:ability_amore/app/utils/customeTextField/myTextField.dart';
import 'package:flutter/material.dart';

class CustomDatePicker extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final ValueChanged<DateTime> onDateChanged;
  final double iconSize;

  CustomDatePicker({
    Key? key,
    required this.hintText,
    required this.controller,
    required this.onDateChanged,
    this.iconSize = 24.0, // default size for the icon
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MyTextFeild(
      hintText: hintText,
      keyboardType: TextInputType.datetime,
      controller: controller,
      suffix: IconButton(
        onPressed: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );
          if (pickedDate != null) {
            controller.text = _formatDate(pickedDate); // Update the text in TextField
            onDateChanged(pickedDate); // Callback to parent to handle state
          }
        },
        icon: Icon(
          Icons.calendar_today_outlined,
          size: iconSize,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }
}
