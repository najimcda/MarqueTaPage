import '../models/book.dart';

class BookService {
  // Identifiant fictif de l'utilisateur connecté.
  static const int _currentUserId = 1;


  final List<Book> _books = [
    const Book(
      id: 1,
      title: 'Les Misérables',
      author: 'Victor Hugo',
      isbn: '9782253096344',
      publisher: 'Le Livre de Poche',
      publicationYear: 1862,
      userId: 1,
      cover: 'https://covers.openlibrary.org/b/isbn/9782253096344-L.jpg',
    ),
    const Book(
      id: 2,
      title: 'L’Étranger',
      author: 'Albert Camus',
      isbn: '9782070360024',
      publisher: 'Gallimard',
      publicationYear: 1942,
      userId: 1,
      cover: 'https://covers.openlibrary.org/b/isbn/9782070360024-L.jpg',
    ),
    const Book(
      id: 3,
      title: 'Le Petit Prince',
      author: 'Antoine de Saint-Exupéry',
      userId: 2,
    ),
  ];

  Future<List<Book>> getBooksForCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _books
        .where((book) => book.userId == _currentUserId)
        .toList();
  }
}
