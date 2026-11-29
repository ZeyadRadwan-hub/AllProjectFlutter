import 'package:beginner_v1dot1/WheatherApp/Provider/WeatherProvider.dart';
import 'package:beginner_v1dot1/WheatherApp/UI/WeatherDetailsScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Wheatherappscreen extends StatelessWidget {
  const Wheatherappscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Weather App'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Consumer<Weatherprovider>(
        builder: (context, value, child) {
          if (value.weathermodel == null) {
            value.fetchWeather();
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.weathermodel!.country.length,
            itemBuilder: (context, index) {
              final data = value.weathermodel!.country[index];
              return ListTile(
                leading: Image.network(data['countryImageUrl']),
                title: Text(data['name']),
                subtitle: Text(data['tempreature']),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Weatherdetailsscreen(index: index),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
