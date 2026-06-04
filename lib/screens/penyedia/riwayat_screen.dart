import 'package:flutter/material.dart';
import 'package:tubes_junkslab/database/database_helper.dart';
import 'package:tubes_junkslab/screens/penyedia/input_waste_screen.dart'; 
import 'package:tubes_junkslab/helpers/preferences_helper.dart';
import 'package:tubes_junkslab/models/waste_item.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

// Fungsi baru untuk mengambil email sebelum memanggil database
  Future<List<Map<String, dynamic>>> _loadHistoryData() async {
    final prefsHelper = PreferencesHelper();
    await prefsHelper.init();
    String activeEmail = prefsHelper.getUserEmail() ?? 'guest';
    
    // Panggil database dan berikan email yang sedang aktif
    return await _databaseHelper.getWasteHistoryWithStatus(activeEmail);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF7FAF5),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _loadHistoryData(), // Memanggil fungsi JOIN dengan email aktif
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Belum ada transaksi limbah.'));
          }

          final listData = snapshot.data!;

          return ListView.builder(
            itemCount: listData.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final rawItem = listData[index];
              final String status = rawItem['status'];
              
              // Konversi map kembali ke Objek Model agar mudah dikirim ke form edit
              final wasteItem = WasteItem.fromMap(rawItem);

              // JIKA STATUS MASIH 'MENUNGGU', AKTIFKAN FITUR DISMISSIBLE (SLIDE TO DELETE)
              if (status == 'Menunggu') {
                return Dismissible(
                  key: Key(wasteItem.id.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    // Dialog konfirmasi sebelum menghapus
                    return await showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Hapus Data?'),
                        content: const Text('Apakah Anda yakin ingin membatalkan dan menghapus input limbah ini?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true), 
                            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                  onDismissed: (direction) async {
                    // Eksekusi fungsi delete dari database_helper Anda
                    await _databaseHelper.deleteWasteItem(wasteItem.id!);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data limbah berhasil dihapus')),
                    );
                  },
                  child: _buildTransactionCard(context, wasteItem, status),
                );
              }

              // JIKA STATUS SUDAH BUKAN 'MENUNGGU' (MISAL: DIAMBIL/SELESAI), TAMPILKAN KARTU BIASA
              return _buildTransactionCard(context, wasteItem, status);
            },
          );
        },
      ),
    );
  }

  // Desain kartu item riwayat Anda
  Widget _buildTransactionCard(BuildContext context, WasteItem item, String status) {
    bool isEditable = status == 'Menunggu';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(item.category, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(item.description),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isEditable ? Colors.orange.shade100 : Colors.green.shade100,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                status,
                style: TextStyle(color: isEditable ? Colors.orange.shade800 : Colors.green.shade800, fontSize: 11),
              ),
            )
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${item.weightKg} kg', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            if (isEditable) ...[
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () {
                  // MASUK KE MODE EDIT DATA
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => InputWasteScreen(wasteItem: item),
                    ),
                  ).then((value) {
                    // Refresh halaman riwayat ketika kembali dari form edit
                    setState(() {});
                  });
                },
              )
            ]
          ],
        ),
      ),
    );
  }
}