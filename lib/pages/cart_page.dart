import 'package:flutter/material.dart';
import '../data/cart_data.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: CartData.cartItems.isEmpty
          ? const Center(child: Text("Cart is empty"))
          : ListView.builder(
              itemCount: CartData.cartItems.length,
              itemBuilder: (context, index) {
                final item = CartData.cartItems[index];

                return ListTile(
                  leading: Image.asset(item["image"]!),
                  title: Text(item["name"]!),
                  subtitle: Text(item["price"]!),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        CartData.cartItems.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}