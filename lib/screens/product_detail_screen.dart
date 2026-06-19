import 'package:flutter/material.dart';
import '../models/product.dart';



class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final VoidCallback addToCart;

  const ProductDetailScreen({
    super.key,

    required this.product,

    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.network(
              product.image,

              height: 250,

              width: double.infinity,

              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              product.title,

              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "${product.price} TL",

              style: const TextStyle(
                fontSize: 22,

                color: Colors.green,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(product.description, style: const TextStyle(fontSize: 16)),

            ElevatedButton.icon(
              onPressed: () {
                addToCart();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Added to cart successfully"),

                    duration: Duration(seconds: 2),
                  ),
                );
              },

              icon: const Icon(Icons.shopping_cart),

              label: const Text("Add To Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
