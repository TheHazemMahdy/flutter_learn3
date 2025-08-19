import 'package:flutter/material.dart';
import 'package:flutter_learn3/button_navigation/button_nav_page.dart';
import 'package:flutter_learn3/button_navigation/favorite_page.dart';
import 'package:flutter_learn3/button_navigation/home_page.dart';
import 'package:flutter_learn3/button_navigation/setting_page.dart';
import 'package:flutter_learn3/drawer/drawer_page.dart';
import 'package:flutter_learn3/gestures/gratitude_page.dart';
import 'package:flutter_learn3/routing_types/first_page.dart';
import 'package:flutter_learn3/routing_types/second_page.dart';
import 'package:flutter_learn3/user_input/user_input_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GratitudePage()
    );
  }
}
