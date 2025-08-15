import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // GANTI sesuai environment kamu
  static const String baseUrl = 'http://127.0.0.1:8000';

  static Map<String, String> _headers([String? token]) => {
        HttpHeaders.acceptHeader: 'application/json',
        if (token != null && token.isNotEmpty)
          HttpHeaders.authorizationHeader: 'Bearer $token',
      };

  Future<bool> register(String name, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/register'),
      headers: {HttpHeaders.acceptHeader: 'application/json'},
      body: {'name': name, 'email': email, 'password': password},
    );
    return res.statusCode >= 200 && res.statusCode < 300;
  }

  Future<bool> login({required String email, required String password}) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/login'),
      headers: {HttpHeaders.acceptHeader: 'application/json'},
      body: {'email': email, 'password': password},
    );

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final data = jsonDecode(res.body);
      final token = data['token'] ?? data['access_token'];
      final user = data['user'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token ?? '');

      if (user != null) {
        await prefs.setInt('userId', user['id'] ?? 0);
        await prefs.setString('name', user['name'] ?? '');
        await prefs.setString('userEmail', user['email'] ?? '');
      }
      return true;
    }
    return false;
  }

  Future<bool> isLoggedIn() async {
    final p = await SharedPreferences.getInstance();
    final t = p.getString('token');
    return t != null && t.isNotEmpty;
  }

  Future<Map<String, String?>> getBasicProfile() async {
    final p = await SharedPreferences.getInstance();
    return {
      'name': p.getString('name'),
      'email': p.getString('userEmail'),
    };
  }

  Future<void> logout() async {
    final p = await SharedPreferences.getInstance();
    final token = p.getString('token');
    try {
      await http.post(
        Uri.parse('$baseUrl/api/logout'),
        headers: _headers(token),
      );
    } catch (_) {}
    await p.clear();
  }

  static Future<String?> getToken() async {
    final p = await SharedPreferences.getInstance();
    return p.getString('token');
  }

  static Future<int?> getUserId() async {
    final p = await SharedPreferences.getInstance();
    return p.getInt('userId');
  }
}
