import 'package:flutter/material.dart';

Widget customTextField(
  String title,
  double height,
  double width,
  TextEditingController controller,
  String? Function(String?)? validator,
  String hintText, [
  TextInputType inputType = TextInputType.text,
]) {
  return Padding(
    padding: const EdgeInsets.only(left: 10.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        Container(
          height: height,
          width: width,
          color: Colors.white,
          child: TextFormField(
            controller: controller,
            keyboardType: inputType,
            validator: validator,
            decoration: InputDecoration(
              hintStyle: TextStyle(color: Colors.grey.shade300),
              hintText: hintText,
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ],
    ),
  );
}
