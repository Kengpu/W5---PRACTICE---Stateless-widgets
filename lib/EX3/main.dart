import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Products',
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(title: const Text('Products')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: const [
              ProductCard(product: Product.dart),
              SizedBox(height: 20),
              ProductCard(product: Product.flutter),
              SizedBox(height: 20),
              ProductCard(product: Product.firebase),
            ],
          ),
        ),
      ),
    );
  }
}

enum Product {
  dart(
    title: 'Dart',
    description: 'The best object-oriented programming language.',
    image: 'assets/dart.png',
    color: Color(0xFF00B4D8),
  ),
  flutter(
    title: 'Flutter',
    description: 'The best mobile widget library for cross-platform apps.',
    image: 'assets/flutter.png',
    color: Color(0xFF42A5F5),
  ),
  firebase(
    title: 'Firebase',
    description: 'The best cloud database and backend service.',
    image: 'assets/firebase.png',
    color: Color(0xFFFFA726),
  );

  final String title;
  final String description;
  final String image;
  final Color color;

  const Product({
    required this.title,
    required this.description,
    required this.image,
    required this.color,
  });
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: product.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Image.asset(product.image, width: 60, height: 60),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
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
