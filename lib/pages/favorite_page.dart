import 'package:book_app/models/book.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Books"),
      ),
      body: ListView.builder(
        itemCount: favoriteBooks.length,
        itemBuilder: (context, index) {
          final book = favoriteBooks[index];

          return ListTile(
            leading: Image.asset(book.image, width: 50),
            title: Text(book.name),
            subtitle: Text(book.categoryBook),
          );
        },
      ),
    );
  }
}