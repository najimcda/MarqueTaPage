import 'package:marquetapage/core/theme/app.colors.dart';
import 'package:marquetapage/features/books/screens/book_form.dart';
import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../services/book_service.dart';
import '../../auth/services/auth_service.dart';


class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final BookService _bookService = BookService();
  final AuthService _authService = AuthService();
  String? _firstName;

  List<Book> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    final books = await _bookService.getBooksForCurrentUser();
    final user = await _authService.getCurrentUser();

    if (!mounted) return;

    setState(() {
      _books = books;
      _isLoading = false;
      _firstName = user['firstName'];
    });
  }


  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }


    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth >= 900
              ? 5
              : constraints.maxWidth >= 600
              ? 3
              : 2;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bonjour ${_firstName ?? ''} !',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.coral,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),

              if (_books.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      'Ta collection est encore vide.\nAjoute ton premier livre !',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: _books.length,
                    itemBuilder: (context, index) {
                      final book = _books[index];

                      return Card(
                        clipBehavior: Clip.antiAlias,
                        margin: EdgeInsets.zero,
                        color: AppColors.ink,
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
                                child: Container(
                                  color: AppColors.ink,
                                  child: book.cover != null &&
                                      book.cover!.isNotEmpty
                                      ? Image.network(
                                    book.cover!,
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) {
                                      return const Center(
                                        child: Icon(
                                          Icons.menu_book,
                                          size: 48,
                                          color: AppColors.background,
                                        ),
                                      );
                                    },
                                  )
                                      : const Center(
                                    child: Icon(
                                      Icons.menu_book,
                                      size: 48,
                                      color: AppColors.background,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                color: AppColors.ink,
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      book.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppColors.background,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      book.author,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppColors.background,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
              builder: (_) => const BookFormScreen(),
            ),
          );

          if (result == true) {
            setState(() {
              _isLoading = true;
            });
            await _loadBooks();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un livre'),
        backgroundColor: AppColors.coral,
        foregroundColor: AppColors.background,
      ),
    );

  }

}
