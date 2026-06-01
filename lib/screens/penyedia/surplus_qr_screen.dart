// import 'package:flutter/material.dart';
// import '../shared/main_navigation.dart';
// class QrValidationScreen extends StatelessWidget {
//   final Map<String, dynamic> transaction;

//   const QrValidationScreen({super.key, required this.transaction});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF7FAF5),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(0xFF006B23)),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text('Validasi Setoran', style: TextStyle(fontWeight: FontWeight.bold)),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.help_outline, color: Color(0xFF006B23)),
//             onPressed: () {},
//           )
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             const Text(
//               'Tunjukkan QR ini ke Petugas',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//             ),
//             const SizedBox(height: 4),
//             const Text(
//               'Kode berlaku selama 15 menit',
//               style: TextStyle(color: Colors.grey, fontSize: 12),
//             ),
//             const SizedBox(height: 24),

//             // Barcode container
//             Card(
//               elevation: 4,
//               shadowColor: const Color(0xFF006B23).withOpacity(0.1),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: Column(
//                   children: [
//                     Image.network(
//                       'https://lh3.googleusercontent.com/aida-public/AB6AXuADNI_yngPGmocKfaG4PlPOFu36qm9cwEiAkaj-uCOiHhv2ddlVdoGVTr-g-oMVcxhTf_QqMyqjylKPKDyO0nWWPl8kbVIkMSj2kfSNcAZuWvJyEeKIXognwTp0g3sCz3O8Rmh3xo3a5W3wxyKQsfKAA9RBurKTYpy9CTVdpcUKbtubWSRMYfqkpouxHuX6gBScf1KpTJ8bsa25-p6CS9z3fnd7NLdEcdA7KuU8lu54CS1Wr020ZLm76KJtmsjhno1pxM7cZIdRZXaq',
//                       width: 200,
//                       height: 200,
//                     ),
//                     const SizedBox(height: 18),
//                     const Text(
//                       'TRX-8829310',
//                       style: TextStyle(
//                         fontFamily: 'Hanken Grotesk',
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF006B23),
//                         letterSpacing: 2,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),

//             // Details Stack
//             _buildDetailTile(Icons.compost, 'Jenis Limbah Makanan', 'Sisa Makanan Organik'),
//             const SizedBox(height: 12),
//             _buildDetailTile(Icons.scale, 'Estimasi Berat', '2.45 kg'),
//             const SizedBox(height: 12),
//             _buildDetailTile(Icons.location_on, 'Lokasi Drop-off', 'Drop Point Kebayoran Baru'),
//             const SizedBox(height: 32),

//             // Action Buttons
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF006B23),
//                 foregroundColor: Colors.white,
//                 minimumSize: const Size.fromHeight(52),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//               child: const Text('Selesai', style: TextStyle(fontWeight: FontWeight.bold)),
//             ),
//             const SizedBox(height: 12),
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               style: TextButton.styleFrom(
//                 minimumSize: const Size.fromHeight(52),
//                 foregroundColor: const Color(0xFF93000a),
//               ),
//               child: const Text('Batalkan Transaksi', style: TextStyle(fontWeight: FontWeight.bold)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailTile(IconData icon, String label, String value) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFFECEFEA)),
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             backgroundColor: const Color(0xFFF7FFF1),
//             child: Icon(icon, color: const Color(0xFF006B23)),
//           ),
//           const SizedBox(width: 14),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
//               Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }