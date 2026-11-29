import 'package:beginner_v1dot1/DemoScreens/CustomWidget/CustomCards.dart';
import 'package:beginner_v1dot1/HomeScreen.dart';
import 'package:flutter/material.dart';

class Products extends StatelessWidget {
  Products({super.key});

  final List<IconData> productIcons = [
    Icons.home,
    Icons.perm_contact_calendar,
    Icons.map,
    Icons.phone,
    Icons.camera_alt,
    Icons.settings,
    Icons.photo,
    Icons.wifi,
    Icons.tv,
    Icons.watch,
  ];

  final List<String> productNames = [
    'Home',
    'Contact',
    'Map',
    'Phone',
    'Camera',
    'Settings',
    'Album',
    'Wifi',
    'Tv',
    'Watch',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Products'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Homescreen()),
              );
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: productIcons.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),

          itemBuilder: (context, index) {
            return Customcards(
              icon: productIcons[index],
              text: productNames[index],
            );
          },
        ),
      ),
    );
  }
}
