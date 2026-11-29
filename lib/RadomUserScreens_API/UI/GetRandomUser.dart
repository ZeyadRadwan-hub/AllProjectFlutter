import 'package:beginner_v1dot1/RadomUserScreens_API/Provider/RandomUsers_Provider.dart';
import 'package:beginner_v1dot1/RadomUserScreens_API/UI/UserDetails.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Getrandomuser extends StatelessWidget {
  const Getrandomuser({super.key});

  @override
  Widget build(BuildContext context) {
    RandomusersProvider randomusersProvider = RandomusersProvider.getObject(
      context,
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Random User',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Consumer<RandomusersProvider>(
        builder: (context, value, child) {
          if (value.isloding) {
            return const Center(child: CircularProgressIndicator());
          }
          if (value.users.isEmpty) {
            return const Center(child: Text('No Users Found.'));
          }
          return ListView.builder(
            itemCount: value.users.length,
            itemBuilder: (context, index) {
              final user = value.users[index];
              return Padding(
                padding: const EdgeInsets.all(10),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Userdetails(user: user),
                      ),
                    );
                  },
                  leading: Image.network(
                    user.picture,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTK9a9fCxtvNDFhh3fx10P2jAaFVt7nE8a_Jpip6qPYQQ&s=10',
                      );
                    },
                  ),
                  title: Text(
                    '${user.firstName + " " + user.lastName}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(user.email),
                  shape: Border.all(),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          randomusersProvider.fetchUsers();
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
