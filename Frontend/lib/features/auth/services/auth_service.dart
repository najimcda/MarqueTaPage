class AuthService {
  // Comptes fictifs conservés en mémoire.
  static final Map<String, String> _users = {};
  static String? _currentUserEmail;

  Object? get currentUserId => null;

  Future<bool> register({
    required String email,
    required String password,
  }) async {
    // Simule un petit délai réseau.
    await Future.delayed(const Duration(milliseconds: 500));

    final normalizedEmail = email.trim().toLowerCase();

    // Vérifie si l'adresse existe déjà.
    if (_users.containsKey(normalizedEmail)) {
      return false;
    }

    // Enregistre le compte fictif.
    _users[normalizedEmail] = password;

    return true;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final normalizedEmail = email.trim().toLowerCase();

    if (!_users.containsKey(normalizedEmail)) {
      return false;
    }

    final passwordIsCorrect = _users[normalizedEmail] == password;

    if (passwordIsCorrect) {
      _currentUserEmail = normalizedEmail;
    }

    return passwordIsCorrect;
  }

  void logout() {
    _currentUserEmail = null;
  }
}
