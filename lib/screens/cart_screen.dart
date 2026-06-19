import 'package:flutter/material.dart';

import '../models/cart_item.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> cartItems;

  const CartScreen({super.key, required this.cartItems});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get total {
    double value = 0;

    for (var item in widget.cartItems) {
      value += item.totalPrice;
    }

    return value;
  }

  void increaseQuantity(CartItem item) {
    setState(() {
      item.quantity++;
    });
  }

  void decreaseQuantity(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        widget.cartItems.remove(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart"), centerTitle: true),

      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text("Your cart is empty", style: TextStyle(fontSize: 20)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),

                    itemCount: widget.cartItems.length,

                    itemBuilder: (context, index) {
                      final item = widget.cartItems[index];

                      return Card(
                        elevation: 4,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(12),

                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),

                                child: Image.network(
                                  item.product.image,

                                  height: 80,

                                  width: 80,

                                  fit: BoxFit.cover,
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      item.product.title,

                                      maxLines: 1,

                                      overflow: TextOverflow.ellipsis,

                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,

                                        fontSize: 17,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      "${item.product.price} TL",

                                      style: const TextStyle(
                                        color: Colors.green,

                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            decreaseQuantity(item);
                                          },

                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                          ),
                                        ),

                                        Text(
                                          "${item.quantity}",

                                          style: const TextStyle(fontSize: 18),
                                        ),

                                        IconButton(
                                          onPressed: () {
                                            increaseQuantity(item);
                                          },

                                          icon: const Icon(
                                            Icons.add_circle_outline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              Text(
                                "${item.totalPrice} TL",

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Text(
                        "Total: ${total.toStringAsFixed(2)} TL",

                        style: const TextStyle(
                          fontSize: 24,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,

                              builder: (context) {
                                return AlertDialog(
                                  title: const Text("✓✨ Checkout complete!"),

                                  content: const Text(
                                    "Built with Flutter & passion 🚀\n\n"
                                    "No real payment needed 😄\n"
                                    "This is a demo shopping experience.\n\n"
                                    "Behind the scenes:\n"
                                    "✓ API integration\n"
                                    "✓ Dynamic UI\n"
                                    "✓ State management\n\n"
                                    "Thanks for exploring Mini Catalog!",
                                  ),

                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },

                                      child: const Text("Continue"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },

                          child: const Text("Checkout"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
