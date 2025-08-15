import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/lap_model.dart';

class LapDetailScreen extends StatelessWidget {
  final Lap lap;
  const LapDetailScreen({Key? key, required this.lap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lap.nama),
        backgroundColor: Colors.green[700],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (lap.image != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(lap.image!, height: 200, fit: BoxFit.cover),
            )
          else
            Container(
              height: 200,
              color: Colors.grey[300],
              child: const Icon(Icons.sports_soccer, size: 100, color: Colors.white),
            ),
          const SizedBox(height: 16),
          Text('Nama: ${lap.nama}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Alamat: ${lap.alamat}', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Text('Tipe: ${lap.tipe}', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Text('Rating: ${lap.rating}/5', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Text('Harga per jam: Rp${lap.harga}', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 16),
          Text('Deskripsi:', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(lap.deskripsi, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
