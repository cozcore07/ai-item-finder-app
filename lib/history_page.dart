import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<String> viewedItems;

  const HistoryPage({super.key, required this.viewedItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Viewed History')),
      body: viewedItems.isEmpty
          ? const Center(child: Text('No recently viewed items.'))
          : ListView.builder(
              itemCount: viewedItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.history),
                  title: Text(viewedItems[index]),
                );
              },
            ),
    );
  }
}
