import 'package:beginner_v1dot1/WheatherApp/Provider/WeatherProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Weatherdetailsscreen extends StatelessWidget {
  const Weatherdetailsscreen({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ProviderObject = Provider.of<Weatherprovider>(context, listen: false);
    final data = ProviderObject.weathermodel!.country[index];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Weather Details'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  data['weatherImageUrl'] ?? 'Photo',
                  fit: BoxFit.cover,
                ),
                Text(data['name']),
                Text('Weather: ' + data['weatherCondition']),
                Text('tempreature: ' + data['tempreature'] + ' C'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
