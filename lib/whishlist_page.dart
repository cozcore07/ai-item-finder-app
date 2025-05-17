import 'package:flutter/material.dart';

class WishlistPage extends StatelessWidget {
  final List<String> wishlistItems;

  const WishlistPage({super.key, required this.wishlistItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: wishlistItems.isEmpty
          ? const Center(child: Text('No items in wishlist.'))
          : ListView.builder(
              itemCount: wishlistItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.favorite),
                  title: Text(wishlistItems[index]),
                );
              },
            ),
    );
  }
}
