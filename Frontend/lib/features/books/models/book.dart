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
}