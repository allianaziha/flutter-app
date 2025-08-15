import 'package:flutter_new/models/booking/payment_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PaymentService {
  static const baseUrl = "http://localhost:8000/api/payments";

  // Create Payment
  static Future<bool> createPayment({
    required int bookingId,
    required String metodePembayaran,
    required String statusPembayaran,
    required double jumlah,
  }) async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'booking_id': bookingId,
        'metode_pembayaran': metodePembayaran,
        'status_pembayaran': statusPembayaran,
        'jumlah': jumlah,
      }),
    );
    return res.statusCode == 201;
  }

  // Update Payment
  static Future<bool> updatePayment({
    required int id,
    required String metodePembayaran,
    required String statusPembayaran,
    required double jumlah,
  }) async {
    final res = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'metode_pembayaran': metodePembayaran,
        'status_pembayaran': statusPembayaran,
        'jumlah': jumlah,
      }),
    );
    return res.statusCode == 200;
  }

  // Delete Payment
  static Future<bool> deletePayment(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/$id"));
    return res.statusCode == 200;
  }

  // Get List Payment
  static Future<List<Payment>> getPayments() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => Payment.fromJson(e)).toList();
    }
    return [];
  }

  // Get Payment by ID
  static Future<Payment?> getPayment(int id) async {
    final res = await http.get(Uri.parse("$baseUrl/$id"));
    if (res.statusCode == 200) {
      return Payment.fromJson(jsonDecode(res.body));
    }
    return null;
  }
}
