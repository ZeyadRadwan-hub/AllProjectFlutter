import 'package:beginner_v1dot1/E-commerce/Custom/CustomCard.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/ProductsProvider%20(1).dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Searchscreen extends StatelessWidget {
  const Searchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Search on your product')),

      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              Provider.of<Productsprovider>(
                context,
                listen: false,
              ).Search(value);
            },
            decoration: InputDecoration(
              hintText: 'Search..',
              prefixIcon: Icon(Icons.search),
            ),
          ),

          Expanded(
            child: Consumer<Productsprovider>(
              builder: (context, value, child) {
                if (value.productmodel == null) {
                  return Center(child: CircularProgressIndicator());
                }

                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: value.searchProducts.length,
                  itemBuilder: (context, index) {
                    return Customcard(product: value.searchProducts[index]);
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
