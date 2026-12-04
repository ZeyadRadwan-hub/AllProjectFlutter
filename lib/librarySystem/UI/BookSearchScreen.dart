import 'package:beginner_v1dot1/librarySystem/Custom/CustomCardSearch.dart';
import 'package:beginner_v1dot1/librarySystem/Providers/BookProvidersLibr.dart';
import 'package:beginner_v1dot1/librarySystem/UI/BookInfoscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Booksearchscreen extends StatelessWidget {
  const Booksearchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Book Search')),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              Provider.of<Bookproviderslibr>(
                context,
                listen: false,
              ).getNamedBook(Bookname: value);
            },
            decoration: InputDecoration(
              hintText: 'Search..',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          Expanded(
            child: Consumer<Bookproviderslibr>(
              builder: (context, value, child) {
                if (value.bookmodelsSearch == null) {
                  return const Center(child: Text('Search for a book'));
                }
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: value.bookmodelsSearch!.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Bookinfoscreen(
                              book: value.bookmodelsSearch![index],
                            ),
                          ),
                        );
                      },
                      child: Customcardsearch(
                        book: value.bookmodelsSearch![index],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
