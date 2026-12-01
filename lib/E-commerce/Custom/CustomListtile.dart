import 'package:beginner_v1dot1/E-commerce/Provider/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Customlisttile extends StatelessWidget {
  Customlisttile({super.key, required this.product});

  dynamic product;

  @override
  Widget build(BuildContext context) {
    Cartprovider cartProvider = Provider.of(context);
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: ListTile(
          leading: SizedBox(
            width: 60,
            height: 60,
            child: Image.network(product['image'], fit: BoxFit.cover),
          ),

          title: Text('Product: ${product['productName']}'),

          subtitle: Text('Price: ${product['price']} EGP'),

          trailing: SizedBox(
            width: 130,
            child: Row(
              children: [
                IconButton(
                  onPressed: () async {
                    ++product['quantity'];
                    await cartProvider.Edit(
                      ProductId: product['id'],
                      Quantity: product['quantity'],
                    );
                  },
                  icon: Icon(Icons.add),
                ),

                Text('${product['quantity']}'),

                IconButton(
                  onPressed: () async {
                    if (product['quantity'] > 1) {
                      --product['quantity'];
                    }
                    await cartProvider.Edit(
                      ProductId: product['id'],
                      Quantity: product['quantity'],
                    );
                  },
                  icon: Icon(Icons.remove),
                ),
                IconButton(
                  onPressed: () async {
                    await cartProvider.Delete(ProductId: product['id']);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(cartProvider.cartmodeldelete!.message),
                      ),
                    );
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
