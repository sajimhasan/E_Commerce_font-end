import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService with ChangeNotifier {
  // IMPORTANT: change this to your backend address
  // For Android emulator use: http://10.0.2.2:8080
  static const String BASE_URL = 'http://localhost:8070';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  String? _token;
  String? get token => _token;

  // Call this to load token from secure storage on app start
  Future<void> loadToken() async {
    _token = await _storage.read(key: 'jwt');
    notifyListeners();
  }

  Future<bool> register(String username, String fullName, String contact, String password) async {
    final url = Uri.parse('$BASE_URL/api/auth/v4/registration');
    final body = jsonEncode({
      "username": username,
      "fullName": fullName,
      "contact": contact,
      "password": password
    });

    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    return res.statusCode == 200 || res.statusCode == 201;
  }

  /// Login endpoint: expects backend to return a JWT token (JSON: { "token": "..." })
  Future<Map<String, dynamic>> login(String username, String password) async {
    final url = Uri.parse('$BASE_URL/api/auth/v4/login'); // adapt if your backend uses /auth/login
    final body = jsonEncode({"username": username, "password": password});

    final res = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (res.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(res.body);
      final token = decoded['token'] ?? decoded['accessToken'] ?? decoded['jwt'];
      if (token == null) {
        return {"ok": false, "message": "Token missing in response"};
      }

      await _storage.write(key: 'jwt', value: token);
      _token = token;
      notifyListeners();
      return {"ok": true, "token": token};
    } else {
      String message = 'Login failed';
      try {
        final Map<String, dynamic> payload = jsonDecode(res.body);
        message = payload['message'] ?? payload['error'] ?? message;
      } catch (_) {}
      return {"ok": false, "message": message};
    }
  }

  Future<void> logout() async {
    _token = null;
    await _storage.delete(key: 'jwt');
    notifyListeners();
  }

  /// Helper to make authenticated GET requests
  Future<http.Response> getAuth(String path) {
    final url = Uri.parse('$BASE_URL$path');
    return http.get(url, headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $_token',
    });
  }
}