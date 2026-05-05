import 'package:flutter/material.dart';
import '../data/cart_data.dart';

class DetailPage extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const DetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Column(
        children: [
          Image.asset(image, height: 250),
          const SizedBox(height: 20),
          Text(name, style: const TextStyle(fontSize: 20)),
          Text(price,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          /// ✅ FIX DI SINI
          ElevatedButton(
            onPressed: () {
              CartData.addItem(name, price, image);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Added to Cart")),
              );
            },
            child: const Text("Add to Cart"),
          )
        ],
      ),
    );
  }
}