import 'package:beginner_v1dot1/E-commerce/Custom/Customtextfield%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/Provider/AuthProvider.dart';
import 'package:beginner_v1dot1/E-commerce/UI/ShoppingScreen.dart';
import 'package:beginner_v1dot1/E-commerce/UI/SignupscreenEcomm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginscreenEcomm extends StatelessWidget {
  LoginscreenEcomm({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final Providerobject = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('LogIn'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Icon(Icons.computer_outlined, size: 150)],
              ),
              Form(
                key: _key,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Customtextfield(
                      isphone: false,
                      ispass: false,
                      isemail: true,
                      check: true,
                      hinttxt: 'Email',
                      urIcon: Icons.person_outline,
                      lenghttxt: 1,
                      urController: emailController,
                    ),
                    const SizedBox(height: 10),

                    Customtextfield(
                      isphone: false,
                      ispass: true,
                      isemail: false,
                      check: true,
                      hinttxt: 'Password',
                      urIcon: Icons.password_rounded,
                      lenghttxt: 8,
                      urController: passController,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState!.validate()) {
                    await Providerobject.LoginReq(
                      email: emailController.text,
                      password: passController.text,
                    );
                    if (Providerobject.login!.status == false) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(Providerobject.login!.message),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Shopping()),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(325, 60),
                  backgroundColor: Colors.deepOrangeAccent,
                ),
                child: Text(
                  'LogIn',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Forget password?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrangeAccent,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignupscreenEcomm(),
                    ),
                  );
                },
                child: Text(
                  'Dont have an account? Sign Up',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
