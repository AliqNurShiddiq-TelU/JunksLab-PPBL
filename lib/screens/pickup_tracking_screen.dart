import 'package:flutter/material.dart';
import 'package:tubes_junkslab/database/database_helper.dart';
import 'package:tubes_junkslab/models/waste_item.dart';
import 'package:tubes_junkslab/models/pickup_status.dart';

class PickupTrackingScreen extends StatefulWidget {
  const PickupTrackingScreen({super.key});

  @override
  State<PickupTrackingScreen> createState() => _PickupTrackingScreenState();
}

class _PickupTrackingScreenState extends State<PickupTrackingScreen> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  late Future<List<WasteItem>> _listedWasteItems;

  @override
  void initState() {
    super.initState();
    _listedWasteItems = _databaseHelper.getListedWasteItems();
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Menunggu Penjemput';
      case 'claimed':
        return 'Sudah Diklaim';
      case 'in_transit':
        return 'Sedang Dijemput';
      case 'completed':
        return 'Selesai';
      case 'cancelled':
        return 'Dibatalkan';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFFFFA500); // Orange
      case 'claimed':
        return const Color(0xFF006B23); // Green
      case 'in_transit':
        return const Color(0xFF0066CC); // Blue
      case 'completed':
        return const Color(0xFF00AA00); // Dark Green
      case 'cancelled':
        return const Color(0xFFCC0000); // Red
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.schedule;
      case 'claimed':
        return Icons.check_circle_outline;
      case 'in_transit':
        return Icons.local_shipping;
      case 'completed':
        return Icons.done_all;
      case 'cancelled':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7FAF5),
        elevation: 0,
        title: const Text(
          'Pantau Status Penjemputan',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF191C1A)),
        ),
      ),
      body: FutureBuilder<List<WasteItem>>(
        future: _listedWasteItems,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text('Error: ${snapshot.error}'),
                ],
              ),
            );
          }

          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inbox_outlined, size: 48, color: Color(0xFFBECABA)),
                  const SizedBox(height: 12),
                  const Text(
                    'Tidak ada limbah yang sedang dipantau',
                    style: TextStyle(color: Color(0xFF6F7A6C)),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/input-waste'),
                    icon: const Icon(Icons.add),
                    label: const Text('Input Limbah Baru'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006B23),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: List.generate(items.length, (index) {
                final item = items[index];
                return FutureBuilder<PickupStatus?>(
                  future: _databaseHelper.getLatestPickupStatus(item.id!),
                  builder: (context, statusSnapshot) {
                    final status = statusSnapshot.data;
                    return _buildTrackingCard(item, status);
                  },
                );
              }),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrackingCard(WasteItem item, PickupStatus? status) {
    final currentStatus = status?.status ?? 'pending';
    final statusLabel = _getStatusLabel(currentStatus);
    final statusColor = _getStatusColor(currentStatus);
    final statusIcon = _getStatusIcon(currentStatus);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          // Header dengan kategori dan status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF7FFF1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              border: Border(
                bottom: BorderSide(color: statusColor, width: 3),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.category,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF191C1A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${item.weightKg} kg',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6F7A6C),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(statusIcon, color: statusColor, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        statusLabel,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Detail Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Deskripsi
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.description_outlined, size: 18, color: Color(0xFF3F4A3D)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Deskripsi', style: TextStyle(fontSize: 11, color: Colors.grey)),
                          Text(item.description, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tanggal Input
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 18, color: Color(0xFF3F4A3D)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Tanggal Input', style: TextStyle(fontSize: 11, color: Colors.grey)),
                        Text(
                          '${item.createdAt.day}/${item.createdAt.month}/${item.createdAt.year} ${item.createdAt.hour}:${item.createdAt.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),

                // Status tracking detail
                if (status != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: statusColor.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (status.claimedBy != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                const Icon(Icons.business, size: 16, color: Color(0xFF006B23)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('Diklaim oleh', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                      Text(status.claimedBy!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (status.driverName != null) ...[
                          Row(
                            children: [
                              const Icon(Icons.person_outline, size: 16, color: Color(0xFF006B23)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Driver', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                    Text('${status.driverName} (${status.driverPhone})', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Action Buttons
          if (currentStatus == 'pending')
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () => _showCancelDialog(item),
                      icon: const Icon(Icons.close),
                      label: const Text('Batalkan'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFFCC0000),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showCancelDialog(WasteItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan Penjemputan?'),
        content: Text('Apakah Anda yakin ingin membatalkan penjemputan limbah ${item.category}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tidak'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Penjemputan dibatalkan')),
              );
            },
            child: const Text('Ya, Batalkan', style: TextStyle(color: Color(0xFFCC0000))),
          ),
        ],
      ),
    );
  }
}
