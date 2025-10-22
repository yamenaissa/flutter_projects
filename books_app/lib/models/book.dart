class Book {
  String id;
  String title;
  String authors;
  String thumbnail;
  String description;

  // Constructor
  Book(this.id, this.title, this.authors, this.thumbnail, this.description);

  // Named factory constructor to create Book from JSON
  factory Book.fromJson(Map<String, dynamic> parsedJson) {
    final String id = parsedJson['id'] ?? '';

    final String title = parsedJson['volumeInfo']['title'] ?? 'No Title';

    // Handle thumbnail (may be null)
    String image = '';
    if (parsedJson['volumeInfo']['imageLinks'] != null) {
      image = parsedJson['volumeInfo']['imageLinks']['thumbnail'] ?? '';
      // Replace http with https for security
      image = image.replaceAll('http://', 'https://');
    }

    // Handle authors (may be null or empty)
    String authors = '';
    if (parsedJson['volumeInfo']['authors'] != null) {
      authors = parsedJson['volumeInfo']['authors'].join(', ');
    }

    // Handle description (may be null)
    final String description =
        parsedJson['volumeInfo']['description'] ?? 'No description available';

    return Book(id, title, authors, image, description);
  }
}
