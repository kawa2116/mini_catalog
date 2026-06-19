import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';
import '../models/cart_item.dart';
import 'cart_screen.dart';
import '../constants/app_constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void addToCart(Product product) {
    setState(() {
      cartItems.add(CartItem(product: product));
    });
  }

  List<CartItem> cartItems = [];

  late Future<List<Product>> productsFuture;

  List<Product> allProducts = [];

  List<Product> filteredProducts = [];

  @override
  void initState() {
    super.initState();

    productsFuture = ProductService.getProducts();
  }

  void searchProduct(String value) {
    setState(() {
      filteredProducts = allProducts.where((product) {
        return product.title.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Catalog"),

        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),

            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (context) => CartScreen(cartItems: cartItems),
                ),
              );
            },
          ),
        ],
      ),

      body: FutureBuilder<List<Product>>(
        future: productsFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (allProducts.isEmpty) {
            allProducts = snapshot.data!;

            filteredProducts = allProducts;
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Banner
              Padding(
                padding: const EdgeInsets.all(12),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),

                  child: Image.network(
                    AppConstants.bannerUrl,

                    height: 180,

                    width: double.infinity,

                    fit: BoxFit.contain,

                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,

                        color: Colors.grey,

                        child: const Center(
                          child: Text("Banner not available"),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),

                child: TextField(
                  onChanged: searchProduct,

                  decoration: const InputDecoration(
                    hintText: "Search products...",

                    prefixIcon: Icon(Icons.search),

                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),

                child: Text(
                  "Products",

                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 10),

              // Products
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),

                  itemCount: filteredProducts.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,

                    childAspectRatio: 0.7,
                  ),

                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: filteredProducts[index],

                      addToCart: addToCart,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
