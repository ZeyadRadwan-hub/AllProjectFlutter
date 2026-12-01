import 'package:beginner_v1dot1/E-commerce/Provider/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Customcard extends StatelessWidget {
  Customcard({super.key, required this.product});
  dynamic product;
  @override
  Widget build(BuildContext context) {
    Cartprovider cartprovider = Provider.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: Image.network(
                product['image'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcXcRzOSsNay6GCHjNf_yS0PvrggVkR3rYxXYcKc3JnA&s',
              ),
            ),
            Text(product['name']),
            Text('Price: ${product['price']} EGP'),
            Text(product['description'] ?? 'No Descroption Found', maxLines: 2),
            ElevatedButton(
              onPressed: () async {
                await cartprovider.Add(ProductId: product['id']);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(cartprovider.cartmodeladd!.message)),
                );
              },
              child: Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
