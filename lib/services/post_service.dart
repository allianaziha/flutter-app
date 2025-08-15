import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:flutter_new/models/post_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PostService {
  // GANTI sesuai tempat kamu jalanin server:
  // - Android emulator: http://10.0.2.2:8000
  // - iOS/desktop:      http://127.0.0.1:8000
  // - Device fisik:     http://IP-LAPTOP:8000
  static const String baseUrl = 'http://127.0.0.1:8000';
  static const String postsUrl = '$baseUrl/api/posts'; // ← TANPA slash di akhir

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Map<String, String> _headers(String? token) => {
        HttpHeaders.acceptHeader: 'application/json',
        if (token != null && token.isNotEmpty)
          HttpHeaders.authorizationHeader: 'Bearer $token',
      };

  static bool _ok(int code) => code >= 200 && code < 300;

  // LIST
  static Future<PostModel> listPosts() async {
    final token = await getToken();
    final res = await http.get(Uri.parse(postsUrl), headers: _headers(token));
    if (_ok(res.statusCode)) {
      return PostModel.fromJson(jsonDecode(res.body));
    }
    throw Exception('Failed to load posts (${res.statusCode})');
  }

  // SHOW
  static Future<DataPost> showPost(int id) async {
    final token = await getToken();
    final res =
        await http.get(Uri.parse('$postsUrl/$id'), headers: _headers(token));
    if (_ok(res.statusCode)) {
      final data = jsonDecode(res.body);
      return DataPost.fromJson(data['data'] ?? data);
    }
    throw Exception('Failed to load post (${res.statusCode})');
  }

  // CREATE
  static Future<bool> createPost(
    String title,
    String content,
    int status, [
    Uint8List? imageBytes,
    String? imageName,
  ]) async {
    final token = await getToken();
    final req = http.MultipartRequest('POST', Uri.parse(postsUrl))
      ..headers.addAll(_headers(token))
      ..fields['title'] = title
      ..fields['content'] = content
      ..fields['status'] = status.toString();

    if (imageBytes != null && imageName != null) {
      req.files.add(http.MultipartFile.fromBytes(
        'foto',
        imageBytes,
        filename: imageName,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    final resp = await req.send();
    return _ok(resp.statusCode);
  }

  // UPDATE (Laravel multipart -> override method)
  static Future<bool> updatePost(
    int id,
    String title,
    String content,
    int status, [
    Uint8List? imageBytes,
    String? imageName,
  ]) async {
    final token = await getToken();
    final req = http.MultipartRequest('POST', Uri.parse('$postsUrl/$id'))
      ..headers.addAll(_headers(token))
      ..fields['_method'] = 'PUT'
      ..fields['title'] = title
      ..fields['content'] = content
      ..fields['status'] = status.toString();

    if (imageBytes != null && imageName != null) {
      req.files.add(http.MultipartFile.fromBytes(
        'foto',
        imageBytes,
        filename: imageName,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    final resp = await req.send();
    return _ok(resp.statusCode);
  }

  // DELETE
  static Future<bool> deletePost(int id) async {
    final token = await getToken();
    final res = await http.delete(
      Uri.parse('$postsUrl/$id'),
      headers: _headers(token),
    );
    return _ok(res.statusCode); // 200/204 dianggap sukses
  }
}