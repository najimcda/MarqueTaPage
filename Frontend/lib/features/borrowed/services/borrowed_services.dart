import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../../../core/services/api_config.dart';
import 'package:marquetapage/features/borrowed/models/borrowed.dart';

class BorrowedService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';

  // resolve avec un chemin absolu : pas de double slash, que baseUrl finisse par / ou non
  Uri _uri(String path) => Uri.parse(ApiConfig.baseUrl).resolve(path);

  Future<Map<String, String>> _headers() async {
    final token = await _storage.read(key: _tokenKey);
    if (token == null || token.isEmpty) {
      throw Exception('Aucun utilisateur connecté.');
    }
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  dynamic _handle(http.Response r, String action) {
    if (r.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    }
    if (r.statusCode == 404) throw Exception('Emprunt introuvable.');
    if (r.statusCode == 409) throw Exception('Cet emprunt est déjà rendu.');
    if (r.statusCode >= 400) {
      throw Exception('$action (${r.statusCode}).');
    }
    if (r.body.isEmpty) return null;
    return jsonDecode(utf8.decode(r.bodyBytes));
  }

  List<Borrowed> _list(dynamic data) => (data as List<dynamic>)
      .map((j) => Borrowed.fromJson(j as Map<String, dynamic>))
      .toList();

  Future<List<Borrowed>> getCollection() async {
    final r = await http.get(_uri('/api/borrowed'), headers: await _headers());
    return _list(_handle(r, 'Impossible de récupérer les emprunts'));
  }

  Future<Borrowed> get(int id) async {
    final r = await http.get(_uri('/api/borrowed/$id'), headers: await _headers());
    return Borrowed.fromJson(_handle(r, 'Impossible de récupérer l’emprunt'));
  }

  Future<Borrowed> create(Borrowed borrowed) async {
    final response = await http.post(
      _uri('/api/borrowed'),
      headers: await _headers(),
      body: jsonEncode(
        Borrowed.toRequest(
          title: borrowed.title,
          author: borrowed.author,
          borrowDate: borrowed.borrowDate,
          dueDate: borrowed.dueDate,
        ),
      ),
    );

    final data = _handle(
      response,
      'Erreur lors de l’ajout',
    );

    return Borrowed.fromJson(
      data as Map<String, dynamic>,
    );
  }
  Future<Borrowed> update(Borrowed borrowed) async {
    final response = await http.put(
      _uri('/api/borrowed/${borrowed.id}'),
      headers: await _headers(),
      body: jsonEncode(
        Borrowed.toRequest(
          title: borrowed.title,
          author: borrowed.author,
          borrowDate: borrowed.borrowDate,
          dueDate: borrowed.dueDate,
        ),
      ),
    );

    final data = _handle(
      response,
      'Erreur lors de la modification',
    );

    return Borrowed.fromJson(
      data as Map<String, dynamic>,
    );
  }


  Future<Borrowed> giveBack(int id) async {
    final r = await http.post(_uri('/api/borrowed/$id/return'),
        headers: await _headers());
    return Borrowed.fromJson(_handle(r, 'Erreur lors du retour'));
  }

  Future<List<Borrowed>> upcoming() async {
    final r = await http.get(_uri('/api/borrowed/upcoming'),
        headers: await _headers());
    return _list(_handle(r, 'Impossible de récupérer les alertes'));
  }
}
