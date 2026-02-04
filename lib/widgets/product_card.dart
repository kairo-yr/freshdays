import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int quantity = 1;

  void increment() {
    setState(() {
      quantity++;
    });
  }

  void decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Image.asset(
            widget.product.imagePath,
            fit: BoxFit.contain,
          ),
        ),
const SizedBox(height: 8),
        const SizedBox(height: 10),
        Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      child: Text(
        widget.product.name,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    const SizedBox(width: 8),
    Text(
  widget.product.priceLabel,
  style: const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.green,
  ),
),

  ],
),

        const SizedBox(height: 10),
       LayoutBuilder(
  builder: (context, constraints) {
    final isNarrow = constraints.maxWidth < 220;

    if (isNarrow) {
      // 📱 Small cards → stack vertically
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: decrement,
                icon: const Icon(Icons.remove),
              ),
              Text(
                quantity.toString(),
                style: const TextStyle(fontSize: 16),
              ),
              IconButton(
                onPressed: increment,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false)
                    .addToCart(widget.product, quantity);
              },
              child: const Text('Add to Cart'),
            ),
          ),
        ],
      );
    } else {
      // 🖥️ Wide cards → horizontal layout
      return Row(
        children: [
          IconButton(
            onPressed: decrement,
            icon: const Icon(Icons.remove),
          ),
          Text(
            quantity.toString(),
            style: const TextStyle(fontSize: 16),
          ),
          IconButton(
            onPressed: increment,
            icon: const Icon(Icons.add),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              Provider.of<CartProvider>(context, listen: false)
                  .addToCart(widget.product, quantity);
            },
            child: const Text('Add to Cart'),
          ),
        ],
      );
    }
  },
),

      ],
    ),
  ),
);
  }
}
