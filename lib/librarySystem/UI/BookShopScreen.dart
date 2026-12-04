import 'package:beginner_v1dot1/librarySystem/Custom/CustomListile.dart';
import 'package:beginner_v1dot1/librarySystem/Providers/BookProvidersLibr.dart';
import 'package:beginner_v1dot1/librarySystem/UI/BookInfoscreen.dart';
import 'package:beginner_v1dot1/librarySystem/UI/BookSearchScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Bookshopscreen extends StatelessWidget {
  const Bookshopscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Book Shop'),
        actions: [
          Padding(
            padding: EdgeInsets.all(10),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Booksearchscreen()),
                );
              },
              icon: Icon(Icons.search),
            ),
          ),
        ],
      ),
      body: Consumer<Bookproviderslibr>(
        builder: (context, value, child) {
          if (value.bookmodels == null) {
            value.fetchBooks();
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.bookmodels!.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Bookinfoscreen(book: value.bookmodels![index]),
                    ),
                  );
                },
                child: Customlistile(book: value.bookmodels![index]),
              );
            },
          );
        },
      ),
    );
  }
}
