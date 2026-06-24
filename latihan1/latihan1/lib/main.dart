import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<List<dynamic>> loadProducts() async {
    String jsonString =
        await rootBundle.loadString(
          'assets/data/products.json',
        );

    return jsonDecode(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Produk'),
        ),
        body: FutureBuilder(
          future: loadProducts(),
          builder: (context, snapshot) {

            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            var products = snapshot.data!;

            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(
                    products[index]['nama'],
                  ),
                  subtitle: Text(
                    'Rp ${products[index]['harga']}',
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}