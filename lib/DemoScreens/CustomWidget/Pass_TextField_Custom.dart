import 'package:flutter/material.dart';

class PassTextfieldCustom extends StatelessWidget {
  const PassTextfieldCustom({
    super.key,
    required this.hinttext,
    required this.numberoflength,
    required this.textController,
  });

  final String hinttext;
  final int numberoflength;
  final TextEditingController textController;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $hinttext';
        }
        if (value.length < numberoflength) {
          return 'The minimum length is: $numberoflength';
        }
        return null;
      },
      controller: textController,
      obscureText: true,
      enableSuggestions: false,
      autocorrect: false,
      decoration: InputDecoration(
        //To Color the TextField
        filled: true,
        fillColor: Colors.purple.withValues(alpha: 0.08),

        //About icon and label text
        prefixIcon: const Icon(Icons.lock, size: 20),
        labelText: hinttext,
        labelStyle: const TextStyle(color: Colors.black),

        //To the shape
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
