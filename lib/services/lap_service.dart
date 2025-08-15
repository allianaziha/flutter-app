import 'dart:typed_data';
import 'package:flutter_new/models/booking/lap_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LapService {
  static const baseUrl = 'http://your-backend-url/api/laps';

  static Future<List<Lap>> getLaps() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode == 200) {
      final list = json.decode(res.body) as List;
      return list.map((e) => Lap.fromJson(e)).toList();
    }
    return [];
  }

  static Future<bool> createLap({
    required String nama,
    required String alamat,
    required String tipe,
    required int rating,
    required int harga,
    required String deskripsi,
    Uint8List? imageBytes,
    String? imageName,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(baseUrl));
    request.fields.addAll({
      'nama': nama,
      'alamat': alamat,
      'tipe': tipe,
      'rating': rating.toString(),
      'harga': harga.toString(),
      'deskripsi': deskripsi,
    });
    if (imageBytes != null && imageName != null) {
      request.files.add(http.MultipartFile.fromBytes('image', imageBytes, filename: imageName));
    }
    final res = await request.send();
    return res.statusCode == 201;
  }

  static Future<bool> updateLap({
    required int id,
    required String nama,
    required String alamat,
    required String tipe,
    required int rating,
    required int harga,
    required String deskripsi,
    Uint8List? imageBytes,
    String? imageName,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/$id?_method=PUT'));
    request.fields.addAll({
      'nama': nama,
      'alamat': alamat,
      'tipe': tipe,
      'rating': rating.toString(),
      'harga': harga.toString(),
      'deskripsi': deskripsi,
    });
    if (imageBytes != null && imageName != null) {
      request.files.add(http.MultipartFile.fromBytes('image', imageBytes, filename: imageName));
    }
    final res = await request.send();
    return res.statusCode == 200;
  }

  static Future<bool> deleteLap(int id) async {
    final res = await http.delete(Uri.parse('$baseUrl/$id'));
    return res.statusCode == 204;
  }
}
