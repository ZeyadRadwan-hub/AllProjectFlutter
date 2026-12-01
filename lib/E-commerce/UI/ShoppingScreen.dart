import 'package:beginner_v1dot1/E-commerce/Custom/CustomCard.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/CartProvider.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/ProductsProvider%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/UI/CartShoppingScreen%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/UI/SearchScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Shopping extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Shopping'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Searchscreen()),
              );
            },
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cartshoppingscreen()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Consumer<Productsprovider>(
        builder: (context, value, child) {
          if (value.productmodel == null) {
            value.fetchProducts();
            return const Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: value.productmodel!.data.length,
            itemBuilder: (context, index) {
              var product = value.productmodel!.data[index];
              return Customcard(product: value.productmodel!.data[index]);
            },
          );
        },
      ),
    );
  }
}
