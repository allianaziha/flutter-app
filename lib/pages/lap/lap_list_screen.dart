import 'package:flutter/material.dart';
import 'package:flutter_new/models/booking/lap_model.dart';
import 'package:flutter_new/pages/lap/create_lap_screen.dart';
import 'package:flutter_new/pages/lap/edit_lap_screen.dart';
import 'package:flutter_new/pages/lap/lap_detail_screen.dart';
import 'package:flutter_new/services/lap_service.dart';

class LapListScreen extends StatefulWidget {
  const LapListScreen({Key? key}) : super(key: key);

  @override
  State<LapListScreen> createState() => _LapListScreenState();
}

class _LapListScreenState extends State<LapListScreen> {
  List<Lap> _laps = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchLaps();
  }

  Future<void> _fetchLaps() async {
    setState(() => _isLoading = true);
    _laps = await LapService.getLaps();
    setState(() => _isLoading = false);
  }

  Future<void> _deleteLap(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Lap'),
        content: const Text('Yakin ingin menghapus lapangan ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (confirmed == true) {
      final success = await LapService.deleteLap(id);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lapangan berhasil dihapus'), backgroundColor: Colors.green),
        );
        _fetchLaps();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Lapangan'),
        backgroundColor: Colors.green[700],
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final created = await Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const CreateLapScreen()));
              if (created == true) _fetchLaps();
            },
          )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _laps.isEmpty
              ? const Center(child: Text('Belum ada lapangan'))
              : ListView.builder(
                  itemCount: _laps.length,
                  itemBuilder: (_, i) {
                    final lap = _laps[i];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: lap.image != null
                            ? Image.network(lap.image!, width: 60, height: 60, fit: BoxFit.cover)
                            : const Icon(Icons.sports_soccer, size: 40),
                        title: Text(lap.nama),
                        subtitle: Text('${lap.tipe} • Rp${lap.harga}/jam'),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LapDetailScreen(lap: lap)));
                        },
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.orange),
                              onPressed: () async {
                                final updated = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => EditLapScreen(lap: lap)),
                                );
                                if (updated == true) _fetchLaps();
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteLap(lap.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
