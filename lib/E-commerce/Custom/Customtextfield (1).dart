import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
  Customtextfield({
    super.key,
    required this.ispass,
    required this.isemail,
    required this.check,
    required this.hinttxt,
    required this.urIcon,
    required this.lenghttxt,
    required this.urController,
    required this.isphone,
  });

  final bool ispass;
  final bool isemail;
  final bool check;
  final bool isphone;
  final String hinttxt;
  final IconData urIcon;
  final int lenghttxt;
  final TextEditingController urController;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextFormField(
        validator: (value) {
          if (check) {
            if (value == null || value.isEmpty) {
              return 'Pls fill the text field';
            }
            if (value.length < lenghttxt) {
              return 'The lenghth msut be bigger than $lenghttxt';
            }
            if (isphone) {
              if (value.length < 11 && value.length > 11) {
                return 'The phone must be 11 number';
              }
            }
            if (isemail) {
              if (!value.contains('@')) {
                return 'Write the right email';
              }
            }
          }
          return null;
        },
        controller: urController,
        obscureText: ispass,
        decoration: InputDecoration(
          prefixIcon: Padding(
            padding: const EdgeInsets.fromLTRB(12, 5, 5, 6),
            child: Icon(urIcon, size: 30),
          ),
          border: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(30)),
          ),
          fillColor: Colors.deepPurple.shade50,
          filled: true,
          hoverColor: Colors.white,
          hint: Text(hinttxt),
        ),
      ),
    );
  }
}
