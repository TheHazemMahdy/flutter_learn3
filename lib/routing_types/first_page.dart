import 'package:flutter/material.dart';
import 'package:flutter_learn3/routing_types/second_page.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Page'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/second',
            );
          },
          child: const Text('Go to Second Page'),
        ),
      ),
    );
  }
}
