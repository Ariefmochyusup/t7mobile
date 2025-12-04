import 'package:flutter/material.dart';
import 'package:praktikumt7/models/keranjang.dart';
import 'package:provider/provider.dart';

class Keranjangscreen extends StatelessWidget {
  const Keranjangscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Kamu'),
        backgroundColor: Colors.deepOrange,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              final item = value.items[index];
              return ListTile(
                title: Text(item.namaProduct),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    value.removeItem(item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${item.namaProduct} dihapus'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
