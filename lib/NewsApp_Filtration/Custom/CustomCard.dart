import 'package:flutter/material.dart';

class Customcard extends StatelessWidget {
  new({super.key, required this.model});
  dynamic model;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: Column(
          children: [
            Image.network(
              model['urlToImage'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVvY7n7MXlU4EMTWA803-t_wN_Llq080u9gQj7eOuMHA&s=10',
            ),
            Text(
              model['title'] ?? 'No Title Found',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              maxLines: 2,
            ),
            Text(
              model['description'] ?? 'No Description Found',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w200),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
