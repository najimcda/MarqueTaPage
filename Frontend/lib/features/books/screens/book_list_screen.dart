import 'package:marquetapage/features/auth/screens/login.screen.dart';
import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../services/book_service.dart';
import '../../../core/widgets/app_header.dart';
import '../../auth/services/auth_service.dart';


class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final BookService _bookService = BookService();

  List<Book> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    final books = await _bookService.getBooksForCurrentUser();

    if (!mounted) return;

    setState(() {
      _books = books;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppHeader(
        onLogout: () {
          AuthService().logout();

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const LoginScreen(),
            ),
                (route) => false,
          );
        },
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _books.isEmpty
          ? const Center(
        child: Text(
          'Ta collection est encore vide.\nAjoute ton premier livre !',
          textAlign: TextAlign.center,
        ),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount =
          constraints.maxWidth >= 900
              ? 5
              : constraints.maxWidth >= 600
              ? 3
              : 2;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 0.68,
            ),
            itemCount: _books.length,
            itemBuilder: (context, index) {
              final book = _books[index];

              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Livre sélectionné : ${book.title}',
                        ),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: book.cover != null &&
                            book.cover!.isNotEmpty
                            ? Image.network(
                          book.cover!,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.menu_book,
                                size: 48,
                              ),
                            );
                          },
                        )
                            : const Center(
                          child: Icon(
                            Icons.menu_book,
                            size: 48,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              book.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
