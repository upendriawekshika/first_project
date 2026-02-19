import 'package:first_project/Book.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Book()));
}

class Book extends StatefulWidget {
  const Book({super.key});

  @override
  State<Book> createState() => _BookState();
}

class _BookState extends State<Book> {
  List<BookDetails> books = [
    BookDetails(title: "Above the salt", author: "tom"),
    BookDetails(title: "The Great Gatsby", author: "Sam"),
    BookDetails(title: "The new naturals", author: "jack"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Book Details")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(books[index].title.toString()),
                  trailing: Text(books[index].author.toString()),
                  onTap: () {
                    print(
                      books[index].title.toString() +
                          " " +
                          books[index].author.toString(),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
