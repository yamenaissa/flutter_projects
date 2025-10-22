import 'package:flutter/material.dart';
import '../data/http_helper.dart';
import '../models/book.dart';

class BookListScreen extends StatefulWidget {
  @override
  _BookListScreenState createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  List<Book> books = [];
  late bool isLargeScreen;
  late HttpHelper helper;

  @override
  void initState() {
    super.initState();
    helper = HttpHelper();

    // Fetch books about Flutter
    helper.getBooks('flutter').then((List<Book> value) {
      setState(() {
        books = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Determine screen size
    if (MediaQuery.of(context).size.width > 600) {
      isLargeScreen = true;
    } else {
      isLargeScreen = false;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Books'),
        backgroundColor: Colors.blue,
      ),
      body: books.isEmpty
          ? Center(child: CircularProgressIndicator())
          : GridView.count(
              // Responsive layout
              childAspectRatio: isLargeScreen ? 8 : 5,
              crossAxisCount: isLargeScreen ? 2 : 1,
              padding: EdgeInsets.all(10),
              children: List.generate(books.length, (index) {
                return Card(
                  elevation: 3,
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                      books[index].title,
                      style: TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      books[index].authors,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    leading: books[index].thumbnail.isEmpty
                        ? CircleAvatar(child: Icon(Icons.book))
                        : CircleAvatar(
                            backgroundImage: NetworkImage(
                              books[index].thumbnail,
                            ),
                          ),
                    onTap: () {
                      // Show book details when tapped
                      _showBookDetails(books[index]);
                    },
                  ),
                );
              }),
            ),
    );
  }

  // Show book details in a dialog
  void _showBookDetails(Book book) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(book.title),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (book.thumbnail.isNotEmpty)
                  Center(child: Image.network(book.thumbnail, height: 200)),
                SizedBox(height: 10),
                Text(
                  'Authors: ${book.authors}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(book.description),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
