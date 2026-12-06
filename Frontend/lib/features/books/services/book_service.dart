import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../core/services/api_config.dart';
import '../models/book.dart';

class BookService {
  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';

  Future<List<Book>> getBooksForCurrentUser() async {
    final token = await _storage.read(key: _tokenKey);

    if (token == null || token.isEmpty) {
      throw Exception('Aucun utilisateur connecté.');
    }

    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/api/books'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Impossible de récupérer les livres (${response.statusCode})',
      );
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((json) => Book.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
