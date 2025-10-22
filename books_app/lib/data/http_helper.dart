import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import '../models/book.dart';

class HttpHelper {
  // Google Books API endpoint
  final String authority = 'www.googleapis.com';
  final String path = '/books/v1/volumes';

  // Method to get books based on search query
  Future<List<Book>> getBooks(String query) async {
    // Build parameters
    Map<String, dynamic> params = {
      'q': query, // Search query
      'maxResults': '40', // Maximum number of results
    };

    // Create URI
    Uri uri = Uri.https(authority, path, params);

    print('Fetching books from: $uri');

    // Make HTTP GET request
    http.Response result = await http.get(uri);

    // Check if request was successful (status code 200)
    if (result.statusCode == 200) {
      // Parse JSON response
      final jsonResponse = json.decode(result.body);

      // Get the 'items' array from response
      final booksMap = jsonResponse['items'];

      // Convert each item to Book object
      List<Book> books = booksMap.map<Book>((i) => Book.fromJson(i)).toList();

      return books;
    } else {
      print('Request failed with status: ${result.statusCode}');
      return [];
    }
  }
}
