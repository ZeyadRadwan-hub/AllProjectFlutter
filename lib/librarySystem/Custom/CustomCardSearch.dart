import 'package:flutter/material.dart';

class Customcardsearch extends StatelessWidget {
  Customcardsearch({super.key, required this.book});

  dynamic book;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              book.imageUrl,
              width: 80,
              height: 100,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 8),

            Text(
              book.title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(
              'Author: ${book.author}',
              style: const TextStyle(fontSize: 12),
            ),

            const SizedBox(height: 5),

            Text(
              'Price: ${book.price} EGP',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 5),

            Text(
              '⭐ ${book.rate}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
