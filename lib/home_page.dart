import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Door Bell',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: false,
      ),
      body: Builder(
        builder: (context) {
          return Center(
            child: ElevatedButton.icon(
              onPressed: () {
                final snackBar = SnackBar(
                  content: const Text('Ringing!'),
                  backgroundColor: Colors.green,
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              label: const Text('Ring'),
              icon: const Icon(Icons.door_back_door, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}