import 'package:marquetapage/features/auth/screens/login_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'package:marquetapage/core/theme/app.colors.dart';
import 'package:marquetapage/core/theme/app_text_styles.dart';
import 'package:marquetapage/core/widgets/app_buttons.dart';
import 'package:marquetapage/core/widgets/app_text_fields.dart';

import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // FORMULAIRE
  final _formKey = GlobalKey<FormState>();

  // CONTRÔLEURS
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // SERVICE D'AUTHENTIFICATION
  final AuthService _authService = AuthService();

  // ÉTAT DE LA PAGE
  final bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // INSCRIPTION

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final success = await _authService.register(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Votre compte a bien été créé !'),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Identifiants invalides'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Une erreur est survenue lors de l’inscription.',
          ),
        ),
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
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Marque ta Page',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.h1.copyWith(
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 32),

                    Text(
                      'Créer un compte',
                      style: AppTextStyles.h2,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Ton espace bibliothèque à portée de main.',
                      style: AppTextStyles.body,
                    ),

                    const SizedBox(height: 28),

                    AppTextField(
                      label: 'Prénom',
                      hint: 'Ton prénom',
                      controller: _firstNameController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Le prénom est obligatoire.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    AppTextField(
                      label: 'Nom',
                      hint: 'Ton nom',
                      controller: _lastNameController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Le nom est obligatoire.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    AppTextField(
                      label: 'Adresse e-mail',
                      hint: 'exemple@email.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'L’adresse e-mail est obligatoire.';
                        }

                        final emailRegex =
                        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                        if (!emailRegex.hasMatch(value.trim())) {
                          return 'Adresse e-mail invalide.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    AppTextField(
                      label: 'Mot de passe',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Le mot de passe est obligatoire.';
                        }

                        if (value.length < 8 || value.length > 64) {
                          return 'Le mot de passe doit contenir entre 8 et 64 caractères.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    AppButton(
                      label: 'Créer mon compte',
                      isLoading: _isLoading,
                      onPressed: _register,
                    ),

                    const SizedBox(height: 20),

                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Déjà un compte ? Se connecter',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
