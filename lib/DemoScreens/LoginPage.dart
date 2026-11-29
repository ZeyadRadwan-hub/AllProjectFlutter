import 'package:beginner_v1dot1/DemoScreens/CustomWidget/Pass_TextField_Custom.dart';
import 'package:beginner_v1dot1/DemoScreens/CustomWidget/TextField_Custom.dart';
import 'package:beginner_v1dot1/DemoScreens/Products.dart';
import 'package:beginner_v1dot1/DemoScreens/SignUp.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final _key = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Login'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Products()),
              );
            },
            icon: Icon(Icons.dashboard_sharp),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('images/Login.png'),
              Text(
                'Welcome Back',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              Text('Enter ur data to login'),
              const SizedBox(height: 20),
              Form(
                key: _key,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextfieldCustom(
                      hinttext: 'Username',
                      icon: const Icon(Icons.person),
                      textController: _usernameController,
                      check: true,
                      checkEmail: false,
                      numberoflength: 4,
                    ),
                    const SizedBox(height: 20),
                    PassTextfieldCustom(
                      hinttext: 'Password',
                      numberoflength: 5,
                      textController: _passController,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_key.currentState!.validate()) {
                          if (_usernameController.text.trim() ==
                                  'Zeyad Radwan' &&
                              _passController.text.trim() == 'Pass123') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Welcome Back'),
                                backgroundColor: Colors.green,
                                duration: Duration(seconds: 3),
                              ),
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Products(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'The Username Or Password Is Wrong',
                                ),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 3),
                              ),
                            );
                          }
                          _passController.clear();
                          _usernameController.clear();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please fill in the required fields correctly',
                              ),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 3),
                            ),
                          );
                          _passController.clear();
                          _usernameController.clear();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        fixedSize: Size(275, 50),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(color: Colors.purple),
                      ),
                    ),
                    const SizedBox(height: 25),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Signup()),
                        );
                      },
                      child: Text('Already have an acount? SignUp'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
