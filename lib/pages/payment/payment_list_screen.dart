import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/payment_model.dart';
import 'package:flutter_new/services/payment_service.dart';
import 'package:flutter_new/pages/payment/create_payment_screen.dart';
import 'package:flutter_new/pages/payment/detail_payment_screen.dart';
import 'package:flutter_new/pages/payment/edit_payment_screen.dart';

class PaymentListScreen extends StatefulWidget {
  const PaymentListScreen({Key? key}) : super(key: key);

  @override
  State<PaymentListScreen> createState() => _PaymentListScreenState();
}

class _PaymentListScreenState extends State<PaymentListScreen> {
  List<Payment> _payments = [];
  bool _isLoading = true;

  Future<void> _loadPayments() async {
    setState(() => _isLoading = true);
    _payments = await PaymentService.getPayments();
    setState(() => _isLoading = false);
  }

  Future<void> _deletePayment(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Payment?"),
        content: const Text("Apakah Anda yakin ingin menghapus payment ini?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("Batal")),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("Hapus")),
        ],
      ),
    );
    if (confirmed ?? false) {
      final success = await PaymentService.deletePayment(id);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Payment berhasil dihapus"), backgroundColor: Colors.green));
        await _loadPayments();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Payment"), backgroundColor: Colors.green[700]),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadPayments,
              child: ListView.builder(
                itemCount: _payments.length,
                itemBuilder: (context, index) {
                  final p = _payments[index];
                  return ListTile(
                    title: Text("Booking ID: ${p.bookingId}"),
                    subtitle: Text("Jumlah: Rp ${p.jumlah} | Status: ${p.statusPembayaran}"),
                    trailing: PopupMenuButton(
                      itemBuilder: (_) => [
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        const PopupMenuItem(value: 'detail', child: Text('Detail')),
                        const PopupMenuItem(value: 'delete', child: Text('Hapus')),
                      ],
                      onSelected: (value) {
                        if (value == 'edit') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => EditPaymentScreen(payment: p)))
                              .then((_) => _loadPayments());
                        } else if (value == 'detail') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPaymentScreen(payment: p)));
                        } else if (value == 'delete') {
                          _deletePayment(p.id);
                        }
                      },
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[700],
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreatePaymentScreen(bookingId: 1, totalHarga: 0), // default bookingId
            )).then((_) => _loadPayments()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
