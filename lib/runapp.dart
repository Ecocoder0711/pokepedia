import 'package:flutter/material.dart';
import 'package:pokepedia/screens/login_screen.dart';

class Pokepedia extends StatelessWidget {
  const Pokepedia({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokepedia',
      debugShowCheckedModeBanner: false,
      // theme: ThemeData(
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),
      home: LoginScreen(),
    );
  }
}
