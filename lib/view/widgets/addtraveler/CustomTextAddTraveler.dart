import 'package:flutter/material.dart';

class CustomTextAddTraveler extends StatelessWidget {
  final String labeltext;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  const CustomTextAddTraveler({
    super.key,
    required this.labeltext, required this.controller, this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      decoration: InputDecoration(
        labelText: labeltext,
        border: OutlineInputBorder(),
      ),
      textAlign: TextAlign.right,
    );
  }
}
