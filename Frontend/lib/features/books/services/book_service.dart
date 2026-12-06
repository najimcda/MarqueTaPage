import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../core/services/api_config.dart';
import '../models/book.dart';

class BookService {
  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';

  Future<String> _getToken() async {
    final token = await _storage.read(key: _tokenKey);

    if (token == null || token.isEmpty) {
      throw Exception('Aucun utilisateur connecté.');
    }

    return token;
  }

  Future<Map<String, String>> _getHeaders() async {
    final token = await _getToken();

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  dynamic _handleResponse(http.Response response, String action) {
    if (response.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }

    if (response.statusCode == 404) {
      throw Exception('Livre introuvable.');
    }

    if (response.statusCode >= 400) {
      throw Exception('$action (${response.statusCode}).');
    }

    if (response.body.isEmpty) {
      return null;
    }

    return jsonDecode(utf8.decode(response.bodyBytes));
  }

  // Récupération de la collection ou recherche par titre/auteur.
  Future<List<Book>> getBooksForCurrentUser({String search = ''}) async {
    final token = await _storage.read(key: _tokenKey);

    if (token == null || token.isEmpty) {
      throw Exception('Aucun utilisateur connecté.');
    }

    final uri = Uri.parse('${ApiConfig.baseUrl}/api/books').replace(
      queryParameters: search.trim().isEmpty
          ? null
          : {'search': search.trim()},
    );

    final response = await http.get(
      uri,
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

  // Récupération du détail d'un livre.
  Future<Book> getBookById(int id) async {
    final token = await _storage.read(key: _tokenKey);

    if (token == null || token.isEmpty) {
      throw Exception('Aucun utilisateur connecté.');
    }

    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/api/books/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 404) {
      throw Exception('Livre introuvable.');
    }

    if (response.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }

    if (response.statusCode != 200) {
      throw Exception('Impossible de récupérer le livre.');
    }

    return Book.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  // Ajout d'un livre.
  Future<Book> createBook({
    required String title,
    required String author,
    String? cover,
    String? isbn,
    String? publisher,
    int? publicationYear,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/books'),
      headers: await _getHeaders(),
      body: jsonEncode({
        'title': title.trim(),
        'author': author.trim(),
        'cover': cover,
        'isbn': isbn,
        'publisher': publisher,
        'publicationYear': publicationYear,
      }),
    );

    if (response.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }

    if (response.statusCode != 201) {
      throw Exception(
        'Erreur lors de l’ajout du livre (${response.statusCode}).',
      );
    }

    final data =
    jsonDecode(utf8.decode(response.bodyBytes))
    as Map<String, dynamic>;

    return Book.fromJson(data);
  }

  // Modification d'un livre.
  Future<Book> updateBook({
    required int id,
    required String title,
    required String author,
    String? cover,
    String? isbn,
    String? publisher,
    int? publicationYear,
  }) async {
    final response = await http.put(
      Uri.parse('${ApiConfig.baseUrl}/api/books/$id'),
      headers: await _getHeaders(),
      body: jsonEncode({
        'title': title.trim(),
        'author': author.trim(),
        'cover': cover,
        'isbn': isbn,
        'publisher': publisher,
        'publicationYear': publicationYear,
      }),
    );

    final data = _handleResponse(response, 'Erreur lors de la modification');

    return Book.fromJson(data as Map<String, dynamic>);
  }

// Suppression d'un livre.
  Future<void> deleteBook(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/api/books/$id'),
      headers: await _getHeaders(),
    );

    _handleResponse(response, 'Erreur lors de la suppression');
  }
}
