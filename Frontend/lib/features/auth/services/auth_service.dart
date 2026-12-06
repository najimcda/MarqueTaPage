import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../core/services/api_config.dart';

class AuthService {
  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';

  String? _currentUserId;

  String? get currentUserId => _currentUserId;

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'email': email.trim(),
        'password': password,
      }),
    );

    if (response.statusCode == 201) {
      return true;
    }

    if (response.statusCode == 409) {
      return false;
    }

    throw Exception(
      'Erreur lors de l’inscription (${response.statusCode})',
    );
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email.trim(),
        'password': password,
      }),
    );

    if (response.statusCode == 401) {
      return false;
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Erreur lors de la connexion (${response.statusCode})',
      );
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final token = data['token'] as String?;

    if (token == null || token.isEmpty) {
      throw Exception('Le serveur n’a pas renvoyé de token.');
    }

    await _storage.write(key: _tokenKey, value: token);

    return true;
  }

  Future<Map<String, dynamic>> getCurrentUser() async {
    final token = await _storage.read(key: _tokenKey);

    if (token == null) {
      throw Exception('Aucun utilisateur connecté.');
    }

    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/api/auth/me'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 401) {
      await logout();
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Impossible de récupérer le profil (${response.statusCode})',
      );
    }

    final user = jsonDecode(response.body) as Map<String, dynamic>;
    _currentUserId = user['id']?.toString();

    return user;
  }

  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
    _currentUserId = null;
  }

  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }
}
