import 'package:beginner_v1dot1/E-commerce/Custom/CustomListtile.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartshoppingscreen extends StatelessWidget {
  const Cartshoppingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Your cart')),

      body: Consumer<Cartprovider>(
        builder: (context, value, child) {
          if (value.cartmodelget == null) {
            value.fetchProducts();

            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: value.cartmodelget!.data!.length,

            itemBuilder: (context, index) {
              return Customlisttile(product: value.cartmodelget!.data![index]);
            },
          );
        },
      ),
    );
  }
}
