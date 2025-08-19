import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        Card(
          margin: const EdgeInsets.all(10),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: const Icon(Icons.account_circle, size: 50, color: Colors.teal),
            title: const Text(
              'Leon',
              style: TextStyle(fontSize: 24, color: Colors.teal),
            ),
            subtitle: Text(
              'You donot mean this shi,',
              style: TextStyle(
                fontSize: 14,
                color: Colors.teal[400],
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
        ),
        Card(
          margin: const EdgeInsets.all(10),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: const Icon(Icons.account_circle, size: 50, color: Colors.teal),
            title: const Text(
              'Franklin',
              style: TextStyle(fontSize: 24, color: Colors.teal),
            ),
            subtitle: Text(
              'The hell I do',
              style: TextStyle(
                fontSize: 14,
                color: Colors.teal[400],
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
        ),
        Card(
          margin: const EdgeInsets.all(10),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: const Icon(Icons.account_circle, size: 50, color: Colors.teal),
            title: const Text(
              'Franklin',
              style: TextStyle(fontSize: 24, color: Colors.teal),
            ),
            subtitle: Text(
              'I built this shit, Me Brick by Brick, And I wont let you tear it down because YOU DONOT LIKE HOW OTHER NIGGA TALK',
              style: TextStyle(
                fontSize: 14,
                color: Colors.teal[400],
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
        ),

      ],
    ));
  }
}
