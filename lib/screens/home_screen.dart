import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beespoke Mall'),
        backgroundColor: Colors.deepPurple[50],
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Container(
                  height: 400,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text("Browsing History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Divider(),
                      Expanded(
                        child: provider.history.isEmpty 
                          ? const Center(child: Text("No history yet"))
                          : ListView.builder(
                              itemCount: provider.history.length,
                              itemBuilder: (ctx, i) => ListTile(
                                leading: const Icon(Icons.history_outlined),
                                title: Text(provider.history[i]),
                              ),
                            ),
                      ),
                    ],
                  ),
                ),
              );
            },
          )
        ],
      ),
      body: provider.isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: provider.items.length,
            itemBuilder: (ctx, i) {
              final product = provider.items[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: Image.network(product.image, width: 40, fit: BoxFit.contain),
                  title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text('\$${product.price}'),
                  trailing: IconButton(
                    icon: Icon(product.isLiked ? Icons.favorite : Icons.favorite_border),
                    color: Colors.red,
                    onPressed: () => provider.toggleLike(product.id),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DetailsScreen(product: product)),
                    );
                  },
                ),
              );
            },
          ),
    );
  }
}