import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/lap_model.dart';
import 'package:flutter_new/services/lap_service.dart';
import 'package:image_picker/image_picker.dart';

class EditLapScreen extends StatefulWidget {
  final Lap lap;
  const EditLapScreen({Key? key, required this.lap}) : super(key: key);

  @override
  State<EditLapScreen> createState() => _EditLapScreenState();
}

class _EditLapScreenState extends State<EditLapScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _alamatController;
  late TextEditingController _tipeController;
  late TextEditingController _ratingController;
  late TextEditingController _hargaController;
  late TextEditingController _deskripsiController;

  Uint8List? _imageBytes;
  String? _imageName;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.lap.nama);
    _alamatController = TextEditingController(text: widget.lap.alamat);
    _tipeController = TextEditingController(text: widget.lap.tipe);
    _ratingController = TextEditingController(text: widget.lap.rating.toString());
    _hargaController = TextEditingController(text: widget.lap.harga.toString());
    _deskripsiController = TextEditingController(text: widget.lap.deskripsi);
  }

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

  Future<void> _updateLap() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final success = await LapService.updateLap(
      id: widget.lap.id,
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
        const SnackBar(content: Text('Lap berhasil diperbarui'), backgroundColor: Colors.green),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memperbarui lap'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Lap'), backgroundColor: Colors.green[700]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama'), validator: (v) => v==null||v.isEmpty?'Nama wajib diisi':null),
              TextFormField(controller: _alamatController, decoration: const InputDecoration(labelText: 'Alamat'), validator: (v) => v==null||v.isEmpty?'Alamat wajib diisi':null),
              TextFormField(controller: _tipeController, decoration: const InputDecoration(labelText: 'Tipe'), validator: (v) => v==null||v.isEmpty?'Tipe wajib diisi':null),
              TextFormField(controller: _ratingController, decoration: const InputDecoration(labelText: 'Rating'), keyboardType: TextInputType.number, validator: (v){
                final n = int.tryParse(v??'');
                if(n==null || n<0 || n>5) return 'Rating 0-5';
                return null;
              }),
              TextFormField(controller: _hargaController, decoration: const InputDecoration(labelText: 'Harga'), keyboardType: TextInputType.number, validator: (v)=>v==null||v.isEmpty?'Harga wajib diisi':null),
              TextFormField(controller: _deskripsiController, decoration: const InputDecoration(labelText: 'Deskripsi'), maxLines: 4, validator: (v)=>v==null||v.isEmpty?'Deskripsi wajib diisi':null),
              const SizedBox(height: 16),
              if(_imageBytes!=null)
                ClipRRect(child: Image.memory(_imageBytes!, height: 200, fit: BoxFit.cover)),
              TextButton.icon(
                icon: const Icon(Icons.photo),
                label: Text(_imageBytes==null?'Ganti Gambar':'Ganti Gambar'),
                onPressed: _pickImage,
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _isLoading?_updateLap:_updateLap,
                  child: _isLoading?const CircularProgressIndicator(color: Colors.white):const Text('Simpan Perubahan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
