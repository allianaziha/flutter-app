import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/booking_model.dart';
import 'package:flutter_new/models/booking/lap_model.dart';

class BookingDetailScreen extends StatelessWidget {
  final Booking booking;
  const BookingDetailScreen({Key? key, required this.booking}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lap = booking.lap; // ambil detail lap

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Booking"),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lap.nama, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (lap.image != null && lap.image!.isNotEmpty)
              Image.network(
                lap.image!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            const SizedBox(height: 16),
            Text("Alamat: ${lap.alamat}", style: const TextStyle(fontSize: 16)),
            Text("Tipe: ${lap.tipe}", style: const TextStyle(fontSize: 16)),
            Text("Rating: ${lap.rating}", style: const TextStyle(fontSize: 16)),
            Text("Harga per Jam: Rp ${lap.harga}", style: const TextStyle(fontSize: 16)),
            const Divider(height: 32, thickness: 1),
            Text("Tanggal Pesanan: ${booking.tanggalPesanan}", style: const TextStyle(fontSize: 16)),
            Text("Jam Main: ${booking.jamMain}", style: const TextStyle(fontSize: 16)),
            Text("Total Harga: Rp ${booking.totalHarga}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
            Text("Status: ${booking.status}", style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
