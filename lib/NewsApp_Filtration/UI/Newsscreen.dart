import 'package:beginner_v1dot1/NewsApp_Filtration/Custom/CustomCard.dart';
import 'package:beginner_v1dot1/NewsApp_Filtration/Providers/NewsAppProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Newsscreen extends StatelessWidget {
  const Newsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('News Cloud')),

      body: Consumer<Newsappprovider>(
        builder: (context, value, child) {
          if (value.newsmodel == null) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: value.newsmodel!.articles.length,
            itemBuilder: (context, index) {
              return Customcard(model: value.newsmodel!.articles[index]);
            },
          );
        },
      ),
    );
  }
}
