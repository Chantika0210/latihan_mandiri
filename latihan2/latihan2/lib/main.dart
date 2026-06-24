import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<List<dynamic>> fetchPosts() async {

    final response =
        await http.get(
          Uri.parse(
            'https://jsonplaceholder.typicode.com/posts',
          ),
        );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Gagal mengambil data');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Data Posts'),
        ),
        body: FutureBuilder(
          future: fetchPosts(),
          builder: (context, snapshot) {

            if (snapshot.connectionState ==
                ConnectionState.waiting) {

              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return const Center(
                child: Text('Terjadi Error'),
              );
            }

            var posts = snapshot.data!;

            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(
                    posts[index]['title'],
                  ),
                  subtitle: Text(
                    posts[index]['body'],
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