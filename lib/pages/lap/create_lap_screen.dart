import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_new/services/lap_service.dart'; // harus sesuai LapService
import 'package:image_picker/image_picker.dart';

class CreateLapScreen extends StatefulWidget {
  const CreateLapScreen({Key? key}) : super(key: key);

  @override
  State<CreateLapScreen> createState() => _CreateLapScreenState();
}

class _CreateLapScreenState extends State<CreateLapScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _alamatController = TextEditingController();
  final _tipeController = TextEditingController();
  final _ratingController = TextEditingController();
  final _hargaController = TextEditingController();
  final _deskripsiController = TextEditingController();

  Uint8List? _imageBytes;
  String? _imageName;
  bool _isLoading = false;

  @override
  void dispose() {
    _namaController.dispose();
    _alamatController.dispose();
    _tipeController.dispose();
    _ratingController.dispose();
    _hargaController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _imageBytes = bytes;
        _imageName = image.name;
      });
    }
  }

  Future<void> _createLap() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final success = await LapService.createLap(
      nama: _namaController.text,
      alamat: _alamatController.text,
      tipe: _tipeController.text,
      rating: int.tryParse(_ratingController.text) ?? 0,
      harga: int.tryParse(_hargaController.text) ?? 0,
      deskripsi: _deskripsiController.text,
      imageBytes: _imageBytes,
      imageName: _imageName,
    );

    setState(() => _isLoading = false);

    if (success && mounted) {
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lap berhasil dibuat'), backgroundColor: Colors.green),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuat lap'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Lapangan'), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama Lapangan'),
                validator: (v) => v == null || v.isEmpty ? 'Nama lapangan wajib diisi' : null,
              ),
              TextFormField(
                controller: _alamatController,
                decoration: const InputDecoration(labelText: 'Alamat'),
                validator: (v) => v == null || v.isEmpty ? 'Alamat wajib diisi' : null,
              ),
              TextFormField(
                controller: _tipeController,
                decoration: const InputDecoration(labelText: 'Tipe Lapangan'),
                validator: (v) => v == null || v.isEmpty ? 'Tipe lapangan wajib diisi' : null,
              ),
              TextFormField(
                controller: _ratingController,
                decoration: const InputDecoration(labelText: 'Rating (0-5)'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  if (n == null || n < 0 || n > 5) return 'Rating harus 0-5';
                  return null;
                },
              ),
              TextFormField(
                controller: _hargaController,
                decoration: const InputDecoration(labelText: 'Harga per jam'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Harga wajib diisi' : null,
              ),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                validator: (v) => v == null || v.isEmpty ? 'Deskripsi wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              if (_imageBytes != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.memory(_imageBytes!, height: 200, fit: BoxFit.cover),
                ),
              TextButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.photo),
                label: Text(_imageBytes == null ? 'Pilih Gambar' : 'Ganti Gambar'),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _createLap,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Simpan Lapangan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
