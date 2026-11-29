import 'package:beginner_v1dot1/RadomUserScreens_API/Models/UserModel.dart';
import 'package:flutter/material.dart';

class Userdetails extends StatelessWidget {
  final UserModel user;

  const Userdetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'User Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Card(
            shadowColor: Colors.grey,
            elevation: 15,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(user.picture),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    '${user.firstName} ${user.lastName}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(user.email),

                  const SizedBox(height: 10),

                  Text('${user.city}, ${user.country}'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
