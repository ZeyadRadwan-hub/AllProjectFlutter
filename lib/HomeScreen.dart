import 'package:beginner_v1dot1/DemoScreens/SignUp.dart';
import 'package:beginner_v1dot1/E-commerce/UI/SignupscreenEcomm.dart';
import 'package:beginner_v1dot1/NewsApp_Filtration/UI/ButtomsScreen.dart';
import 'package:beginner_v1dot1/RadomUserScreens_API/UI/GetRandomUser.dart';
import 'package:beginner_v1dot1/ToDoListApp/UI/TodolistScreen.dart';
import 'package:beginner_v1dot1/WheatherApp/UI/SignUpScreen.dart';
import 'package:beginner_v1dot1/librarySystem/UI/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:beginner_v1dot1/RadomUserScreens_API/Provider/RandomUsers_Provider.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Home'),
        actions: [
          Padding(
            padding: EdgeInsets.all(15),
            child: Icon(Icons.flutter_dash, size: 25),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: const Text('Demo Pages'),
                  ),
                  const SizedBox(height: 15, width: 15),
                  ElevatedButton(
                    onPressed: () {
                      RandomusersProvider.getObject(context).fetchUsers();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Getrandomuser(),
                        ),
                      );
                    },
                    child: const Text('Random Users API'),
                  ),
                  const SizedBox(height: 15, width: 15),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signupscreen()),
                      );
                    },
                    child: Text('Weather App'),
                  ),
                  const SizedBox(height: 15, width: 15),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignupscreenEcomm(),
                        ),
                      );
                    },
                    child: Text('E-commerce'),
                  ),

                  const SizedBox(height: 15, width: 15),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    },
                    child: Text('Library'),
                  ),

                  const SizedBox(height: 15, width: 15),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Buttomsscreen(),
                        ),
                      );
                    },
                    child: Text('News App Filtration'),
                  ),

                  const SizedBox(height: 15, width: 15),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Todolistscreen(),
                        ),
                      );
                    },
                    child: Text('To Do List'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
