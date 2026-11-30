import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../widgets/product_widgets.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const CatalogPage({super.key, required this.onToggleTheme});

  void openProductDetails(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(product: sampleProducts[index]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechStore Catalog'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            tooltip: 'Toggle light and dark mode',
            icon: Icon(
              Theme.of(context).brightness == Brightness.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;

          // Mobile layout: Below 600 pixels
          if (screenWidth < 600) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: sampleProducts.length,
              itemBuilder: (context, index) {
                return ProductTile(
                  product: sampleProducts[index],
                  onTap: () => openProductDetails(context, index),
                );
              },
            );
          }

          // Tablet: 2 columns
          // Desktop: 3 columns
          final columnCount = screenWidth < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sampleProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columnCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              return ProductCard(
                product: sampleProducts[index],
                onTap: () => openProductDetails(context, index),
              );
            },
          );
        },
      ),
    );
  }
}
