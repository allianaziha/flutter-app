import 'dart:convert';
import 'package:flutter_new/models/booking/booking_model.dart';
import 'package:http/http.dart' as http;

class BookingService {
  static const String baseUrl = 'http://localhost:8000/api'; // ganti sesuai backend

  static Future<List<Booking>> getBookings() async {
    final response = await http.get(Uri.parse('$baseUrl/bookings'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Booking.fromJson(e)).toList();
    } else {
      throw Exception("Gagal load booking");
    }
  }

  static Future<bool> createBooking({
    required int userId,
    required int lapId,
    required String tanggalPesanan,
    required int jamMain,
    required int totalHarga,
    required String status,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/bookings'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'user_id': userId,
        'lap_id': lapId,
        'tanggal_pesanan': tanggalPesanan,
        'jam_main': jamMain,
        'total_harga': totalHarga,
        'status': status,
      }),
    );
    return response.statusCode == 201;
  }

  static Future<bool> updateBooking({
    required int bookingId,
    required String tanggalPesanan,
    required int jamMain,
    required int totalHarga,
    required String status,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/bookings/$bookingId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'tanggal_pesanan': tanggalPesanan,
        'jam_main': jamMain,
        'total_harga': totalHarga,
        'status': status,
      }),
    );
    return response.statusCode == 200;
  }

  static Future<bool> deleteBooking(int bookingId) async {
    final response = await http.delete(Uri.parse('$baseUrl/bookings/$bookingId'));
    return response.statusCode == 200;
  }

  static Future<int?> getUserId() async {
    // contoh return userId = 1, sesuaikan kalau ada login
    return 1;
  }
}
