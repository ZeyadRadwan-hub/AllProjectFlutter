import 'package:beginner_v1dot1/E-commerce/Provider/AuthProvider.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/CartProvider.dart';
import 'package:beginner_v1dot1/E-commerce/Provider/ProductsProvider%20(1).dart';
import 'package:beginner_v1dot1/HomeScreen.dart';
import 'package:beginner_v1dot1/NewsApp_Filtration/Providers/NewsAppProvider.dart';
import 'package:beginner_v1dot1/RadomUserScreens_API/Provider/RandomUsers_Provider.dart';
import 'package:beginner_v1dot1/ToDoListApp/Provider/NewTodolistProvider.dart';
import 'package:beginner_v1dot1/WheatherApp/Provider/LoginProvider.dart';
import 'package:beginner_v1dot1/WheatherApp/Provider/SignUpProvider.dart';
import 'package:beginner_v1dot1/WheatherApp/Provider/WeatherProvider.dart';
import 'package:beginner_v1dot1/librarySystem/Providers/AuthProviderLibr.dart';
import 'package:beginner_v1dot1/librarySystem/Providers/BookProvidersLibr.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => RandomusersProvider()),
        ChangeNotifierProvider(create: (context) => Loginprovider()),
        ChangeNotifierProvider(create: (context) => Signupprovider()),
        ChangeNotifierProvider(create: (context) => Weatherprovider()),
        ChangeNotifierProvider(create: (context) => Newtodolistprovider()),
        ChangeNotifierProvider(create: (context) => Authprovider()),
        ChangeNotifierProvider(create: (context) => Cartprovider()),
        ChangeNotifierProvider(create: (context) => Productsprovider()),
        ChangeNotifierProvider(create: (context) => Authproviderlibr()),
        ChangeNotifierProvider(create: (context) => Bookproviderslibr()),
        ChangeNotifierProvider(create: (context) => Newsappprovider()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homescreen()),
    );
  }
}
