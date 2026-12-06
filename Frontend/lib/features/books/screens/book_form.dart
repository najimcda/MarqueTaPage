import 'package:marquetapage/features/auth/screens/login_screen.dart';
import 'package:marquetapage/features/auth/services/auth_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marquetapage/core/theme/app.colors.dart';
import 'package:marquetapage/core/widgets/app_buttons.dart';
import 'package:marquetapage/core/widgets/app_text_fields.dart';
import 'package:marquetapage/core/widgets/app_header.dart';
import 'package:marquetapage/features/books/services/book_service.dart';


class BookFormScreen extends StatefulWidget {
  const BookFormScreen({super.key});

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final BookService _bookService = BookService();

  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _coverController = TextEditingController();
  final _isbnController = TextEditingController();
  final _publisherController = TextEditingController();
  final _yearController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _coverController.dispose();
    _isbnController.dispose();
    _publisherController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _bookService.createBook(
        title: _titleController.text,
        author: _authorController.text,
        cover: _coverController.text.trim().isEmpty
            ? null
            : _coverController.text.trim(),
        isbn: _isbnController.text.trim().isEmpty
            ? null
            : _isbnController.text.trim(),
        publisher: _publisherController.text.trim().isEmpty
            ? null
            : _publisherController.text.trim(),
        publicationYear: _yearController.text.trim().isEmpty
            ? null
            : int.parse(_yearController.text.trim()),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Livre ajouté à ta collection !')),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppHeader(
        onBack: () => Navigator.pop(context),
        onLogout: () async {
          await AuthService().logout();

          if (!context.mounted) return;

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const LoginScreen(),
            ),
                (route) => false,
          );
        },
      ),
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Un nouveau livre dans ta collection !',
                        style: Theme.of(context)
                            .textTheme.headlineSmall
                            ?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),

                      AppTextField(
                        label: 'Titre *',
                        controller: _titleController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Le titre est obligatoire.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'Auteur *',
                        controller: _authorController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'L’auteur est obligatoire.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'URL de la couverture',
                        controller: _coverController,
                        keyboardType: TextInputType.url,
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'ISBN',
                        controller: _isbnController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null &&
                              value.trim().isNotEmpty &&
                              value.trim().length > 13) {
                            return 'L’ISBN ne doit pas dépasser 13 caractères.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'Éditeur',
                        controller: _publisherController,
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: 'Année de publication',
                        controller: _yearController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null &&
                              value.trim().isNotEmpty &&
                              int.tryParse(value.trim()) == null) {
                            return 'Saisissez une année valide.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 28),

                      AppButton(
                        label: 'Ajouter le livre',
                        isLoading: _isLoading,
                        onPressed: _submitForm,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
