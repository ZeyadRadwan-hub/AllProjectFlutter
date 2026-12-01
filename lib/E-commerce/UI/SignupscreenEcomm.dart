import 'package:beginner_v1dot1/E-commerce/Custom/Customtextfield%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/Provider/AuthProvider.dart';
import 'package:beginner_v1dot1/E-commerce/UI/LoginscreenEcomm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupscreenEcomm extends StatelessWidget {
  SignupscreenEcomm({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final ProviderObject = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Sign Up'),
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
                children: [Icon(Icons.account_circle_outlined, size: 150)],
              ),
              Form(
                key: _key,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Customtextfield(
                      isphone: false,
                      ispass: false,
                      isemail: false,
                      check: true,
                      hinttxt: 'Username',
                      urIcon: Icons.person_outline,
                      lenghttxt: 6,
                      urController: usernameController,
                    ),
                    const SizedBox(height: 10),

                    Customtextfield(
                      isphone: false,
                      ispass: false,
                      isemail: true,
                      check: true,
                      hinttxt: 'Email',
                      urIcon: Icons.email_outlined,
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

                    Customtextfield(
                      isphone: true,
                      ispass: false,
                      isemail: false,
                      check: true,
                      hinttxt: 'Phone',
                      urIcon: Icons.phone,
                      lenghttxt: 6,
                      urController: phoneController,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_key.currentState!.validate()) {
                    await ProviderObject.RigsterReq(
                      name: usernameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passController.text,
                    );
                    if (ProviderObject.signup!.status == false) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(ProviderObject.signup!.message),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginscreenEcomm(),
                        ),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(325, 60),
                  backgroundColor: Colors.deepOrangeAccent,
                ),
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginscreenEcomm()),
                  );
                },
                child: Text(
                  'Aleady have an account? Login',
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
