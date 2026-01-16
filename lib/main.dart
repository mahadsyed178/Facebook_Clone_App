import 'package:facebook_clone/Screens/Home_Screen/Search_Screen/Search_Screen.dart' show SearchScreen;
import 'package:facebook_clone/Screens/Home_Screen/home_screen.dart';
import 'package:facebook_clone/Screens/MessageScreen/Message_Screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/search': (context) => SearchScreen(),
        '/message':(context)=> MessageScreen(),
      },

      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
        )
      ),
      home: HomeScreen(),
    );
  }
}
