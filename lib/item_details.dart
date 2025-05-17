import 'package:flutter/material.dart';

class ItemDetailsPage extends StatelessWidget {
  final String itemName;
  final String imageUrl;
  final List<String> prices;
  final List<String> storeLinks;

  const ItemDetailsPage({
    super.key,
    required this.itemName,
    required this.imageUrl,
    required this.prices,
    required this.storeLinks,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            Image.network(imageUrl),
            const SizedBox(height: 16),
            const Text('Price Options:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...List.generate(prices.length, (index) {
              return ListTile(
                title: Text(prices[index]),
                subtitle: Text(storeLinks[index]),
                trailing: Icon(Icons.open_in_new),
                onTap: () {
                  // Add logic to open store link
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
