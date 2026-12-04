import 'package:beginner_v1dot1/librarySystem/Model/BookModels.dart';
import 'package:flutter/material.dart';

class Customlistile extends StatelessWidget {
  Customlistile({super.key, required this.book});

  final Bookmodels book;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Card(
        
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              book.imageUrl,
              fit: BoxFit.cover,
              height: 150,
              width: 110,
            ),

            SizedBox(height: 10),

            Text(
              'Title: ${book.title}',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Text('Price: ${book.price} EGP'),

            Text('${book.rate}'),
          ],
        ),
      ),
    );
  }
}
