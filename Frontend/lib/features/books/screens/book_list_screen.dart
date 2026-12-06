import 'package:marquetapage/core/theme/app.colors.dart';
import 'package:marquetapage/features/books/screens/book_form.dart';
import 'package:marquetapage/features/borrowed/models/borrowed.dart';
import 'package:marquetapage/features/borrowed/services/borrowed_services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../services/book_service.dart';
import '../../auth/services/auth_service.dart';

class BookListScreen extends StatefulWidget {
  final void Function()? onOpenAlerts;

  const BookListScreen({super.key, this.onOpenAlerts});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final BookService _bookService = BookService();
  final AuthService _authService = AuthService();
  final BorrowedService _borrowedService = BorrowedService();
  final TextEditingController _searchController = TextEditingController();

  String? _firstName;
  List<Book> _books = [];
  List<Borrowed> _alerts = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBooks();
    _loadAlerts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAlerts() async {
    try {
      final alerts = await _borrowedService.upcoming();
      if (!mounted) return;
      setState(() => _alerts = alerts);
    } catch (_) {
      // Les alertes ne doivent jamais bloquer l'accueil.
    }
  }

  Future<void> _loadBooks({String search = ''}) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final books = await _bookService.getBooksForCurrentUser(
        search: search,
      );

      final user = await _authService.getCurrentUser();

      if (!mounted) return;

      setState(() {
        _books = books;
        _firstName = user['firstName'];
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _searchBooks(String value) async {
    setState(() {});

    await _loadBooks(search: value);

    if (!mounted) return;

    setState(() {});
  }

  Future<void> _showBookDetails(Book selectedBook) async {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return FutureBuilder<Book>(
          future: _bookService.getBookById(selectedBook.id),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const AlertDialog(
                content: SizedBox(
                  height: 80,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              );
            }

            if (snapshot.hasError || !snapshot.hasData) {
              return AlertDialog(
                title: const Text('Livre introuvable'),
                content: const Text(
                  'Impossible de retrouver les informations de ce livre.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Fermer'),
                  ),
                ],
              );
            }

            final book = snapshot.data!;

            return AlertDialog(
              backgroundColor: AppColors.background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    icon: const Icon(Icons.close),
                    color: AppColors.ink,
                    tooltip: 'Fermer',
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (book.cover != null && book.cover!.isNotEmpty)
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            book.cover!,
                            height: 180,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) {
                              return const Icon(
                                Icons.menu_book,
                                size: 80,
                                color: AppColors.primary,
                              );
                            },
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    _detailRow('Auteur', book.author),
                    _detailRow('ISBN', book.isbn),
                    _detailRow('Éditeur', book.publisher),
                    _detailRow(
                      'Année de publication',
                      book.publicationYear?.toString(),
                    ),
                  ],
                ),
              ),
              actions: [
                Row(
                  children: [
                    // Bouton Supprimer : moitié gauche
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          // Demander confirmation
                          final confirmed = await showDialog<bool>(
                            context: dialogContext,
                            builder: (confirmContext) {
                              return AlertDialog(
                                title: const Text('Supprimer ce livre ?'),
                                content: Text(
                                  'Veux-tu vraiment supprimer "${book.title}" '
                                      'de ta collection ? Cette action est définitive.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(confirmContext, false);
                                    },
                                    child: const Text('Annuler'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(confirmContext, true);
                                    },
                                    child: const Text(
                                      'Supprimer',
                                      style: TextStyle(
                                        color: AppColors.coral,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );

                          if (!dialogContext.mounted) return;
                          if (confirmed != true) return;

                          try {
                            // Supprimer le livre via l'API
                            await _bookService.deleteBook(book.id);

                            if (!dialogContext.mounted) return;

                            // Fermer la fenêtre des détails
                            Navigator.pop(dialogContext);

                            // Actualiser la collection
                            await _loadBooks(search: _searchController.text);

                            if (!mounted) return;

                            ScaffoldMessenger.of(this.context).showSnackBar(
                              const SnackBar(
                                content: Text('Livre supprimé de ta collection !'),
                              ),
                            );
                          } catch (e) {
                            if (!mounted) return;

                            ScaffoldMessenger.of(this.context).showSnackBar(
                              SnackBar(
                                content: Text('Erreur lors de la suppression : $e'),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Supprimer'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.coral,
                          side: const BorderSide(color: AppColors.coral),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Bouton Modifier : moitié droite
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          Navigator.pop(dialogContext);

                          final result = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookFormScreen(book: book),
                            ),
                          );

                          if (result == true && mounted) {
                            await _loadBooks(search: _searchController.text);
                          }
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('Modifier'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _detailRow(String label, String? value) {
    if (value == null || value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.coral,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(color: AppColors.ink),
          ),
        ],
      ),
    );
  }

  Widget _alertBanner() {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: widget.onOpenAlerts,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.coral,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.notifications_active, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _alerts.length == 1
                    ? '1 emprunt à rendre bientôt'
                    : '${_alerts.length} emprunts à rendre bientôt',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    const SizedBox(height: 16),
                    TextField(
                      controller: _searchController,
                      onChanged: _searchBooks,
                      decoration: InputDecoration(
                        hintText: 'Rechercher un titre ou un auteur...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _searchController.clear();
                            _searchBooks('');
                          },
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    if (_alerts.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _alertBanner(),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _errorMessage != null
                    ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
                    : _books.isEmpty
                    ? Center(
                  child: Text(
                    _searchController.text.isNotEmpty
                        ? 'Aucun livre trouvé.'
                        : 'Ta collection est encore vide.\nAjoute ton premier livre !',
                    textAlign: TextAlign.center,
                  ),
                )
                    : GridView.builder(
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
                        onTap: () => _showBookDetails(book),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.stretch,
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
                                  errorBuilder: (context,
                                      error, stackTrace) {
                                    return const Center(
                                      child: Icon(
                                        Icons.menu_book,
                                        size: 48,
                                        color: AppColors
                                            .background,
                                      ),
                                    );
                                  },
                                )
                                    : const Center(
                                  child: Icon(
                                    Icons.menu_book,
                                    size: 48,
                                    color:
                                    AppColors.background,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: AppColors.ink,
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    book.title,
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.background,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    book.author,
                                    maxLines: 1,
                                    overflow:
                                    TextOverflow.ellipsis,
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
            MaterialPageRoute(builder: (_) => const BookFormScreen()),
          );

          if (result == true) {
            _searchController.clear();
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