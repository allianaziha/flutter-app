import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/booking_model.dart';
import 'package:flutter_new/services/booking_service.dart';
import 'package:flutter_new/models/booking/lap_model.dart';

class CreateBookingScreen extends StatefulWidget {
  final Lap? lap;
  const CreateBookingScreen({Key? key, this.lap}) : super(key: key);

  @override
  State<CreateBookingScreen> createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tanggalController = TextEditingController();
  final _jamMainController = TextEditingController();

  int _totalHarga = 0;
  bool _isLoading = false;

  void _calculateTotal() {
    final jam = int.tryParse(_jamMainController.text) ?? 0;
    final hargaPerJam = widget.lap?.harga ?? 0;
    setState(() {
      _totalHarga = jam * hargaPerJam;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final userId = await BookingService.getUserId();
      if (userId == null) throw Exception("User belum login");

      final success = await BookingService.createBooking(
        userId: userId,
        lapId: widget.lap?.id ?? 1,
        tanggalPesanan: _tanggalController.text,
        jamMain: int.parse(_jamMainController.text),
        totalHarga: _totalHarga,
        status: 'pending',
      );

      if (!success) throw Exception("Gagal membuat booking");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Booking berhasil dibuat"), backgroundColor: Colors.green),
      );
      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _jamMainController.addListener(_calculateTotal);
  }

  @override
  void dispose() {
    _tanggalController.dispose();
    _jamMainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Booking"), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tanggalController,
                decoration: const InputDecoration(labelText: "Tanggal Pesanan", border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? "Tanggal wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _jamMainController,
                decoration: const InputDecoration(labelText: "Jam Main", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? "Jam main wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              Text("Total Harga: Rp $_totalHarga",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Simpan Booking", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
