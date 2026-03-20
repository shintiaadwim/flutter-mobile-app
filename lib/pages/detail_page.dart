import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:book_app/models/book.dart';

class DetailPage extends StatefulWidget {
  final Book book;

  const DetailPage({super.key, required this.book});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();

    if (favoriteBooks.contains(widget.book)) {
      isFavorite = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.book.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                if (isFavorite) {
                  favoriteBooks.remove(widget.book);
                  isFavorite = false;
                } else {
                  favoriteBooks.add(widget.book);
                  isFavorite = true;
                }
              });
            },
          )
        ],
      ),
      body: ListView(
        children: [
          // Image Banner
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 3,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(widget.book.image),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Center(
                child: Image.asset(
                  widget.book.image,
                  width: 130,
                ),
              ),
            ),
          ),
          // Book Title
          /// Book Title + Author + Category
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  Text(
                    widget.book.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "by ${widget.book.author}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.book.categoryBook,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Book Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ratingInfo(widget.book.rate),
              bookInfo(widget.book.page.toString(), "Page"),
              bookInfo(widget.book.language, "Language"),
            ],
          ),

          const SizedBox(height: 8),

          // Description Title
          const Padding(
            padding: EdgeInsets.all(3.0),
            child: Text(
              "Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Description Content
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: bookDesc(widget.book.description),
          ),
        ],
      ),
    );
  }
}
// Widget Info (Rating, Page, Language)
Widget bookInfo(String value, String info) {
  return Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      Text(
        info,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
// Widget Description
Widget bookDesc(String desc) {
  return Text(
    desc,
    textAlign: TextAlign.justify,
    style: const TextStyle(
      fontSize: 14,
      height: 1.6,
      fontWeight: FontWeight.w400,
    ),
  );
}
Widget ratingInfo(double rating) {
  int fullStars = rating.floor();
  bool halfStar = (rating - fullStars) >= 0.5;

  return Column(
    children: [
      Row(
        children: [
          ...List.generate(
            fullStars,
                (index) => const Icon(
              Icons.star,
              color: Colors.amber,
              size: 16,
            ),
          ),
          if (halfStar)
            const Icon(
              Icons.star_half,
              color: Colors.amber,
              size: 16,
            ),
        ],
      ),
      Text(
        rating.toString(),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      const Text(
        "Rating",
        style: TextStyle(fontSize: 14),
      ),
    ],
  );
}
