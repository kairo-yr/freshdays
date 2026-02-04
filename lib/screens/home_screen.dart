import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import '../widgets/product_card.dart';
import '../widgets/cart_icon_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FA), // soft modern background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 24,
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 42,
            ),
            const SizedBox(width: 10),
            const Text(
              'Fresh Days',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CartIconButton(),
          ),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1200, // 👈 key for perfect centering
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // SECTION TITLE
                const Text(
                  'Today’s Fresh Picks',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                // PRODUCTS GRID
                Expanded(
  child: LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;

      int crossAxisCount;
      double aspectRatio;

      if (width < 500) {
        // 📱 Small phones → 1 per row
        crossAxisCount = 1;
        aspectRatio = 1.1;
      } else if (width < 800) {
        // 📱 Large phones / small tablets
        crossAxisCount = 2;
        aspectRatio = 0.7;
      } else if (width < 1100) {
        // 🖥 Tablets
        crossAxisCount = 3;
        aspectRatio = 0.65;
      } else {
        // 🖥 Large screens
        crossAxisCount = 4;
        aspectRatio = 0.6;
      }

      return GridView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: aspectRatio,
        ),
        itemCount: dummyProducts.length,
        itemBuilder: (context, index) {
          return ProductCard(
            product: dummyProducts[index],
          );
        },
      );
    },
  ),
),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
