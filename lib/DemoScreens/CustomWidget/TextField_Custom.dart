import 'package:flutter/material.dart';

class TextfieldCustom extends StatelessWidget {
  const TextfieldCustom({
    super.key,
    required this.hinttext,
    required this.icon,
    required this.textController,
    required this.check,
    required this.checkEmail,
    required this.numberoflength,
  });

  final String hinttext;
  final Icon icon;
  final TextEditingController textController;
  final bool checkEmail;
  final bool check;
  final int numberoflength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textController,
      validator: (value) {
        if (check == true) {
          if (value == null || value.isEmpty) { 
            return 'Please enter $hinttext'; 
          }
          if (value.length < numberoflength) {
            return 'The minimum length is: $numberoflength';
          }
          if (checkEmail == true) {
            if (!value.contains('@')) {
              return 'Enter Right Email';
            }
          }
        }
        return null;
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.purple.withValues(alpha: 0.08),
        prefixIcon: icon,
        labelText: hinttext,
        labelStyle: const TextStyle(color: Colors.black),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.purple, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.purple, width: 2),
        ),
      ),
    );
  }
}