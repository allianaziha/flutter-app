import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/payment_model.dart';

class DetailPaymentScreen extends StatelessWidget {
  final Payment payment;
  const DetailPaymentScreen({Key? key, required this.payment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Payment"), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Booking ID: ${payment.bookingId}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Metode Pembayaran: ${payment.metodePembayaran}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Status Pembayaran: ${payment.statusPembayaran}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text("Jumlah: Rp ${payment.jumlah}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}
