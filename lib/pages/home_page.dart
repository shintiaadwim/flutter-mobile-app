import 'package:flutter/material.dart';

import '../main.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'detail_page.dart';
import 'favorite_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String searchText = "";
  String selectedCategory = "All";
  bool isDark = false;

  List<Book> get filteredBooks {
    return listBook.where((book) {

      final matchSearch =
      book.name.toLowerCase().contains(searchText.toLowerCase());

      final matchCategory =
          selectedCategory == "All" ||
              book.categoryBook
                  .toLowerCase()
                  .contains(selectedCategory.toLowerCase());

      return matchSearch && matchCategory;

    }).toList();
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Ziel Library",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          /// DARK MODE BUTTON
          IconButton(
            icon: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () {
              setState(() {
                isDark = !isDark;
              });
              if (isDark) {
                MainApp.of(context).changeTheme(ThemeMode.dark);
              } else {
                MainApp.of(context).changeTheme(ThemeMode.light);
              }
            },
          ),

          /// FAVORITE PAGE
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritePage(),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Let's Read 📚\nImprove Your Skills!",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SEARCH BAR
            TextField(
              decoration: InputDecoration(
                hintText: "Search book...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.cardColor,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 12),

            /// CATEGORY FILTER
            Row(
              children: [

                categoryButton("All"),
                const SizedBox(width: 10),

                categoryButton("Novel"),
                const SizedBox(width: 10),

                categoryButton("Komik"),

              ],
            ),

            const SizedBox(height: 20),

            /// GRID BOOK
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredBooks.length,

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),

              itemBuilder: (context, index) {

                final book = filteredBooks[index];

                return BookCard(
                  book: book,
                  onTap: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(book: book),
                      ),
                    );

                  },
                );

              },
            ),
          ],
        ),
      ),
    );
  }

  /// CATEGORY BUTTON
  Widget categoryButton(String category) {

    final isSelected = selectedCategory == category;

    return GestureDetector(
      onTap: () {

        setState(() {
          selectedCategory = category;
        });

      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: Colors.blue,
          ),
        ),

        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.blue,
          ),
        ),
      ),
    );
  }
}