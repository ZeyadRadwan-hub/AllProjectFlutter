import 'package:beginner_v1dot1/librarySystem/Model/BookModels.dart';
import 'package:flutter/material.dart';

class Bookinfoscreen extends StatelessWidget {
  const Bookinfoscreen({super.key, required this.book});

  final Bookmodels book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Book Info')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Card(
            elevation: 4,
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    book.imageUrl,
                    fit: BoxFit.cover,
                    width: 150,
                    height: 200,
                  ),

                  SizedBox(height: 15),

                  Text(
                    book.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Author: ${book.author}',
                    style: TextStyle(fontSize: 15),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Price: ${book.price} EGP',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  SizedBox(height: 10),

                  Text(
                    book.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),

                  SizedBox(height: 10),

                  Text(
                    '${book.rate}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
