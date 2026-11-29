import 'package:beginner_v1dot1/DemoScreens/CustomWidget/Pass_TextField_Custom.dart';
import 'package:beginner_v1dot1/DemoScreens/CustomWidget/TextField_Custom.dart';
import 'package:beginner_v1dot1/DemoScreens/LoginPage.dart';
import 'package:beginner_v1dot1/DemoScreens/Products.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  Signup({super.key});

  final _key = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('SignUp')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Create your account',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              Form(
                key: _key,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextfieldCustom(
                      check: true,
                      checkEmail: false,
                      numberoflength: 4,
                      textController: usernameController,
                      hinttext: 'Username',
                      icon: const Icon(Icons.person, size: 20),
                    ),
                    const SizedBox(height: 20),
                    TextfieldCustom(
                      check: true,
                      checkEmail: true,
                      numberoflength: 10,
                      textController: emailController,
                      hinttext: 'Email',
                      icon: const Icon(Icons.email, size: 20),
                    ),
                    const SizedBox(height: 20),
                    PassTextfieldCustom(
                      hinttext: 'Password',
                      numberoflength: 5,
                      textController: passwordController,
                    ),
                    const SizedBox(height: 20),
                    PassTextfieldCustom(
                      hinttext: 'Confirm Password',
                      numberoflength: 5,
                      textController: confirmPasswordController,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_key.currentState!.validate()) {
                    if (passwordController.text !=
                        confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Password & Confirm Password Not Match",
                          ),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Account Created Successfully"),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 3),
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Products()),
                      );
                    }
                    passwordController.clear();
                    usernameController.clear();
                    confirmPasswordController.clear();
                    emailController.clear();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please fill in the required fields correctly",
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 3),
                      ),
                    );
                    passwordController.clear();
                    usernameController.clear();
                    confirmPasswordController.clear();
                    emailController.clear();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  fixedSize: Size(275, 50),
                ),
                child: const Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 2,
                      height: 20,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  fixedSize: Size(275, 50),
                ),
                child: Text(
                  'Sign in with google',
                  style: TextStyle(
                    color: Colors.purple,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 35),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: Text('Already have an acount? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
