// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoppingcart_app/models/item_model.dart';
import 'package:shoppingcart_app/provider/cart_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    List<ItemModel> items = [
      ItemModel(
        id: 1,
        name: "Laptop",
        price: 85000,
        image: "https://via.placeholder.com/150",
      ),
      ItemModel(
        id: 2,
        name: "Phone",
        price: 45000,
        image: "https://via.placeholder.com/150",
      ),
      ItemModel(
        id: 3,
        name: "Headphones",
        price: 5000,
        image: "https://via.placeholder.com/150",
      ),
      ItemModel(
        id: 4,
        name: "Keyboard",
        price: 3000,
        image: "https://via.placeholder.com/150",
      ),
    ];

    // Create an ItemModel object
    ItemModel laptop = items[0];

    // Print in the debug console
    print(laptop.name);
    print(laptop.price);

    return Scaffold(
      appBar: AppBar(title: const Text("Shopping Cart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(laptop.name, style: const TextStyle(fontSize: 24)),
            Text(
              "Price: Rs. ${laptop.price}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                cartProvider.addItem(laptop.name);
              },
              child: const Text("Add Laptop"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                cartProvider.removeItem(laptop.name);
              },
              child: const Text("Remove Laptop"),
            ),

            const SizedBox(height: 20),

            Consumer<CartProvider>(
              builder: (context, provider, child) {
                return Text(
                  "Items in Cart: ${provider.cart.length}",
                  style: const TextStyle(fontSize: 22),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
