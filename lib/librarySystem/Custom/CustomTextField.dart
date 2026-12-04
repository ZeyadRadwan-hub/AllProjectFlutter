import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
  Customtextfield({
    super.key,
    required this.Check,
    required this.Ispass,
    required this.Isemail,
    required this.Isphone,
    required this.lengthtxt,
    required this.hinttxt,
    required this.iconCustom,
    required this.textController,
  });

  final bool Check;
  final bool Ispass;
  final bool Isphone;
  final bool Isemail;
  final int lengthtxt;
  final TextEditingController textController;
  final String hinttxt;
  final IconData iconCustom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: TextFormField(
        validator: (value) {
          if (Check) {
            if (value == null || value.isEmpty) {
              return 'Plz Fill The Textbox';
            }
            if (value.length < lengthtxt) {
              return 'The Lenght must be bigger than: $lengthtxt';
            }
            if (Isemail) {
              if (!value.contains('@')) {
                return 'Write the correct email';
              }
            }
            if (Isphone) {
              if (value.length != 11) {
                return 'The phone must be 11 numbers';
              }
            }
          }
          return null;
        },
        obscureText: Ispass,
        controller: textController,
        decoration: InputDecoration(
          hintText: hinttxt,
          prefixIcon: Icon(iconCustom),

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}
