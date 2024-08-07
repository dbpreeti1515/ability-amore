import 'package:flutter/material.dart';
class DIviderWidget extends StatelessWidget {
  const DIviderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Colors.grey.shade200,
      thickness: 1,
      height: 1,
    );
  }
}