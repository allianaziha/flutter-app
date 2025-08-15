import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/booking_model.dart';
import 'package:flutter_new/services/booking_service.dart';

class EditBookingScreen extends StatefulWidget {
  final Booking booking;
  const EditBookingScreen({Key? key, required this.booking}) : super(key: key);

  @override
  State<EditBookingScreen> createState() => _EditBookingScreenState();
}

class _EditBookingScreenState extends State<EditBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tanggalController;
  late TextEditingController _jamMainController;
  int _totalHarga = 0;
  bool _isLoading = false;

  void _calculateTotal() {
    final jam = int.tryParse(_jamMainController.text) ?? 0;
    final hargaPerJam = widget.booking.totalHarga ~/ widget.booking.jamMain;
    setState(() {
      _totalHarga = jam * hargaPerJam;
    });
  }

  Future<void> _submitEdit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final success = await BookingService.updateBooking(
        bookingId: widget.booking.id,
        tanggalPesanan: _tanggalController.text,
        jamMain: int.parse(_jamMainController.text),
        totalHarga: _totalHarga,
        status: widget.booking.status,
      );

      if (!success) throw Exception("Gagal update booking");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Booking berhasil diupdate"), backgroundColor: Colors.green),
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
    _tanggalController = TextEditingController(text: widget.booking.tanggalPesanan);
    _jamMainController = TextEditingController(text: widget.booking.jamMain.toString());
    _calculateTotal();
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
      appBar: AppBar(title: const Text("Edit Booking"), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text("Lap ID: ${widget.booking.lapId}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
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
              Text("Total Harga: Rp $_totalHarga", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
                  onPressed: _isLoading ? null : _submitEdit,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Update Booking", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
