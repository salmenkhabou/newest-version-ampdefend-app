import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_user.dart';

class AuthResult {
  final bool success;
  final String message;
  final AppUser? user;

  const AuthResult({
    required this.success,
    required this.message,
    this.user,
  });
}

class AuthService {
  static const String _usersKey = 'ampdefend_auth_users_v1';
  static const String _sessionKey = 'ampdefend_auth_session_v1';

  static final RegExp _emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

  static Future<AuthResult> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final normalizedName = fullName.trim();
    final normalizedEmail = _normalizeEmail(email);

    if (normalizedName.length < 2) {
      return const AuthResult(
        success: false,
        message: 'Le nom doit contenir au moins 2 caracteres.',
      );
    }

    if (!_emailRegex.hasMatch(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'Veuillez saisir une adresse email valide.',
      );
    }

    if (password.length < 6) {
      return const AuthResult(
        success: false,
        message: 'Le mot de passe doit contenir au moins 6 caracteres.',
      );
    }

    final users = await _loadStoredUsers();
    final alreadyExists = users.any((user) => user['email'] == normalizedEmail);

    if (alreadyExists) {
      return const AuthResult(
        success: false,
        message: 'Un compte existe deja avec cet email.',
      );
    }

    final createdAt = DateTime.now();
    final userMap = <String, dynamic>{
      'fullName': normalizedName,
      'email': normalizedEmail,
      // Demo-only local storage. Do not store plain passwords in production apps.
      'password': password,
      'createdAt': createdAt.toIso8601String(),
    };

    users.add(userMap);
    await _saveStoredUsers(users);

    final appUser = AppUser(
      fullName: normalizedName,
      email: normalizedEmail,
      createdAt: createdAt,
    );

    await _saveSession(appUser);

    return AuthResult(
      success: true,
      message: 'Compte cree avec succes.',
      user: appUser,
    );
  }

  static Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = _normalizeEmail(email);

    if (!_emailRegex.hasMatch(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'Veuillez saisir une adresse email valide.',
      );
    }

    final users = await _loadStoredUsers();
    final matchingUser = users.where((user) {
      return user['email'] == normalizedEmail && user['password'] == password;
    }).cast<Map<String, dynamic>>();

    if (matchingUser.isEmpty) {
      return const AuthResult(
        success: false,
        message: 'Email ou mot de passe incorrect.',
      );
    }

    final userMap = matchingUser.first;
    final appUser = AppUser(
      fullName: userMap['fullName'] as String,
      email: userMap['email'] as String,
      createdAt: DateTime.parse(userMap['createdAt'] as String),
    );

    await _saveSession(appUser);

    return AuthResult(
      success: true,
      message: 'Connexion reussie.',
      user: appUser,
    );
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  static Future<AppUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionJson = prefs.getString(_sessionKey);

    if (sessionJson == null || sessionJson.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(sessionJson) as Map<String, dynamic>;
      return AppUser.fromJson(decoded);
    } catch (_) {
      await prefs.remove(_sessionKey);
      return null;
    }
  }

  static Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }

  static String _normalizeEmail(String email) {
    return email.trim().toLowerCase();
  }

  static Future<List<Map<String, dynamic>>> _loadStoredUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);

    if (usersJson == null || usersJson.isEmpty) {
      return <Map<String, dynamic>>[];
    }

    try {
      final decodedList = jsonDecode(usersJson) as List<dynamic>;
      return decodedList
          .whereType<Map<dynamic, dynamic>>()
          .map((rawMap) => rawMap.map((key, value) {
                return MapEntry(key.toString(), value);
              }))
          .cast<Map<String, dynamic>>()
          .toList();
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
  }

  static Future<void> _saveStoredUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  static Future<void> _saveSession(AppUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, jsonEncode(user.toJson()));
  }
}
