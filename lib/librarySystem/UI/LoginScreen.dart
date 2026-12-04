import 'package:beginner_v1dot1/librarySystem/Custom/CustomTextField.dart';
import 'package:beginner_v1dot1/librarySystem/Providers/AuthProviderLibr.dart';
import 'package:beginner_v1dot1/librarySystem/Services/AuthServices.dart';
import 'package:beginner_v1dot1/librarySystem/UI/BookShopScreen.dart';
import 'package:beginner_v1dot1/librarySystem/UI/SignupScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});

  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final ProviderObject = Provider.of<Authproviderlibr>(
      context,
      listen: false,
    );
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text('Login'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.account_circle_rounded, size: 250),

                const SizedBox(height: 20),
                Customtextfield(
                  Check: true,
                  Isemail: true,
                  Ispass: false,
                  Isphone: false,
                  hinttxt: 'Email',
                  iconCustom: Icons.email_outlined,
                  lengthtxt: 1,
                  textController: emailController,
                ),
                Customtextfield(
                  Check: true,
                  Isemail: false,
                  Ispass: true,
                  Isphone: false,
                  hinttxt: 'Password',
                  iconCustom: Icons.lock_open,
                  lengthtxt: 5,
                  textController: passController,
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () async {
                    if (_key.currentState!.validate()) {
                      await ProviderObject.loginReq(
                        email: emailController.text,
                        password: passController.text,
                      );
                      if (ProviderObject.loginModel!.statusCode == false) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(ProviderObject.loginModel!.message),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Bookshopscreen(),
                          ),
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(325, 50),
                    backgroundColor: Colors.indigoAccent,
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signupscreen()),
                    );
                  },
                  child: Text('Dont have account? Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
