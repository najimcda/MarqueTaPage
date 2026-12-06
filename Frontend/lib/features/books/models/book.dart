class Book {
  final int id;
  final String title;
  final String author;
  final String? cover;
  final String? isbn;
  final String? publisher;
  final int? publicationYear;
  final int userId;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.cover,
    this.isbn,
    this.publisher,
    this.publicationYear,
    required this.userId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final publicationDate = json['publicationYear'];

    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      cover: json['cover'],
      isbn: json['isbn'],
      publisher: json['publisher'],
      publicationYear: publicationDate != null
          ? DateTime.parse(publicationDate).year
          : null,
      userId: json['userId'],
    );
  }
}
