// import 'package:flutter/material.dart';
// import 'package:tubes_junkslab/database/database_helper.dart';
// import 'package:tubes_junkslab/models/pickup_location.dart';
// import 'package:tubes_junkslab/helpers/preferences_helper.dart';

// class SetLocationScheduleScreen extends StatefulWidget {
//   const SetLocationScheduleScreen({super.key});

//   @override
//   State<SetLocationScheduleScreen> createState() => _SetLocationScheduleScreenState();
// }

// class _SetLocationScheduleScreenState extends State<SetLocationScheduleScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _addressController = TextEditingController();
//   final _phoneController = TextEditingController();
  
//   double _latitude = -6.2088;  // Default Jakarta
//   double _longitude = 106.6753;
//   String _startTime = '08:00';
//   String _endTime = '17:00';
  
//   final DatabaseHelper _databaseHelper = DatabaseHelper();
//   final PreferencesHelper _preferencesHelper = PreferencesHelper();
//   bool _isLoading = false;
//   List<PickupLocation> _savedLocations = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadLocations();
//   }

//   Future<void> _loadLocations() async {
//     try {
//       final locations = await _databaseHelper.getAllPickupLocations();
//       setState(() => _savedLocations = locations);
//     } catch (e) {
//       print('Error loading locations: $e');
//     }
//   }

//   Future<void> _selectTime(BuildContext context, bool isStart) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color(0xFF006B23),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null) {
//       final timeString = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
//       setState(() {
//         if (isStart) {
//           _startTime = timeString;
//         } else {
//           _endTime = timeString;
//         }
//       });
//     }
//   }

//   Future<void> _submitLocation() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }

//     setState(() => _isLoading = true);

//     try {
//       final location = PickupLocation(
//         name: _nameController.text,
//         address: _addressController.text,
//         latitude: _latitude,
//         longitude: _longitude,
//         phoneNumber: _phoneController.text,
//         operationalStart: _startTime,
//         operationalEnd: _endTime,
//         isActive: true,
//       );

//       final id = await _databaseHelper.insertPickupLocation(location);
      
//       // Set as default location
//       await _preferencesHelper.setSelectedPickupLocationId(id);

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Lokasi dan jadwal berhasil disimpan!'),
//             backgroundColor: Color(0xFF006B23),
//           ),
//         );
        
//         // Clear form
//         _formKey.currentState!.reset();
//         _nameController.clear();
//         _addressController.clear();
//         _phoneController.clear();
//         _loadLocations();
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error: $e'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() => _isLoading = false);
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _addressController.dispose();
//     _phoneController.dispose();
//     super.dispose();
//   }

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
//         title: const Text(
//           'Set Lokasi & Jadwal',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF191C1A)),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Tab untuk New / Existing
//             DefaultTabController(
//               length: 2,
//               child: Column(
//                 children: [
//                   TabBar(
//                     labelColor: const Color(0xFF006B23),
//                     unselectedLabelColor: const Color(0xFF6F7A6C),
//                     indicatorColor: const Color(0xFF006B23),
//                     tabs: const [
//                       Tab(text: 'Tambah Lokasi Baru'),
//                       Tab(text: 'Lokasi Tersimpan'),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 600,
//                     child: TabBarView(
//                       children: [
//                         // Tab 1: Form Input Lokasi
//                         _buildNewLocationForm(),
//                         // Tab 2: Daftar Lokasi Tersimpan
//                         _buildSavedLocationsList(),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNewLocationForm() {
//     return Form(
//       key: _formKey,
//       child: ListView(
//         padding: const EdgeInsets.symmetric(vertical: 16),
//         children: [
//           // Nama Lokasi
//           const Text(
//             'Nama Lokasi',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3F4A3D)),
//           ),
//           const SizedBox(height: 8),
//           TextFormField(
//             controller: _nameController,
//             decoration: InputDecoration(
//               hintText: 'Misal: Dapur Restoran Utama',
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFFBECABA)),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFF006B23), width: 2),
//               ),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Nama lokasi harus diisi';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 16),

//           // Alamat
//           const Text(
//             'Alamat Lengkap',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3F4A3D)),
//           ),
//           const SizedBox(height: 8),
//           TextFormField(
//             controller: _addressController,
//             maxLines: 2,
//             decoration: InputDecoration(
//               prefixIcon: const Icon(Icons.location_on, color: Color(0xFF3F4A3D)),
//               hintText: 'Jl. Contoh No. 123, Jakarta',
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFFBECABA)),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFF006B23), width: 2),
//               ),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Alamat harus diisi';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 16),

//           // No Telepon
//           const Text(
//             'Nomor Telepon',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3F4A3D)),
//           ),
//           const SizedBox(height: 8),
//           TextFormField(
//             controller: _phoneController,
//             keyboardType: TextInputType.phone,
//             decoration: InputDecoration(
//               prefixIcon: const Icon(Icons.phone, color: Color(0xFF3F4A3D)),
//               hintText: '08123456789',
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFFBECABA)),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: Color(0xFF006B23), width: 2),
//               ),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Nomor telepon harus diisi';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 16),

//           // Jam Operasional Start
//           const Text(
//             'Jam Operasional Mulai',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3F4A3D)),
//           ),
//           const SizedBox(height: 8),
//           GestureDetector(
//             onTap: () => _selectTime(context, true),
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: const Color(0xFFBECABA)),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.access_time, color: Color(0xFF3F4A3D)),
//                   const SizedBox(width: 12),
//                   Text(_startTime, style: const TextStyle(fontSize: 16)),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Jam Operasional End
//           const Text(
//             'Jam Operasional Selesai',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF3F4A3D)),
//           ),
//           const SizedBox(height: 8),
//           GestureDetector(
//             onTap: () => _selectTime(context, false),
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(color: const Color(0xFFBECABA)),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Row(
//                 children: [
//                   const Icon(Icons.access_time, color: Color(0xFF3F4A3D)),
//                   const SizedBox(width: 12),
//                   Text(_endTime, style: const TextStyle(fontSize: 16)),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 32),

//           // Submit Button
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: _isLoading ? null : _submitLocation,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF006B23),
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 elevation: 4,
//               ),
//               child: _isLoading
//                   ? const SizedBox(
//                       height: 20,
//                       width: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                       ),
//                     )
//                   : const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.save_outlined),
//                         SizedBox(width: 8),
//                         Text('Simpan Lokasi & Jadwal', style: TextStyle(fontWeight: FontWeight.bold)),
//                       ],
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSavedLocationsList() {
//     return _savedLocations.isEmpty
//         ? Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Icon(Icons.location_off_outlined, size: 48, color: Color(0xFFBECABA)),
//                 SizedBox(height: 12),
//                 Text('Belum ada lokasi yang tersimpan', style: TextStyle(color: Color(0xFF6F7A6C))),
//               ],
//             ),
//           )
//         : ListView.builder(
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             itemCount: _savedLocations.length,
//             itemBuilder: (context, index) {
//               final location = _savedLocations[index];
//               return Card(
//                 margin: const EdgeInsets.only(bottom: 12),
//                 child: ListTile(
//                   leading: const Icon(Icons.location_on, color: Color(0xFF006B23)),
//                   title: Text(location.name, style: const TextStyle(fontWeight: FontWeight.bold)),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(location.address, maxLines: 1, overflow: TextOverflow.ellipsis),
//                       Text(
//                         '${location.operationalStart} - ${location.operationalEnd}',
//                         style: const TextStyle(fontSize: 11, color: Color(0xFF006B23)),
//                       ),
//                     ],
//                   ),
//                   trailing: const Icon(Icons.chevron_right),
//                   onTap: () {
//                     _preferencesHelper.setSelectedPickupLocationId(location.id!);
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('${location.name} dipilih sebagai lokasi default')),
//                     );
//                   },
//                 ),
//               );
//             },
//           );
//   }
// }
