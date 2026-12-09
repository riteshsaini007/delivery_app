import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Route'), 
        backgroundColor: Colors.orange, 
        foregroundColor: Colors.white
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.map, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              'Google Map Yaha Aayega', 
              style: TextStyle(fontSize: 20)
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Order Complete logic
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order Delivered Successfully!')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white
              ),
              child: const Text('Complete Delivery'),
            )
          ],
        ),
      ),
    );
  }
}