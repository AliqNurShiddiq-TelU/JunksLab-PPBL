class PickupStatus {
  final int? id;
  final int wasteItemId;
  final String status; // 'pending', 'claimed', 'in_transit', 'completed', 'cancelled'
  final String? claimedBy; // Nama penyerap limbah
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? trackingUrl; // URL untuk tracking armada (jika ada)
  final String? driverName;
  final String? driverPhone;

  PickupStatus({
    this.id,
    required this.wasteItemId,
    required this.status,
    this.claimedBy,
    required this.createdAt,
    this.updatedAt,
    this.trackingUrl,
    this.driverName,
    this.driverPhone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'waste_item_id': wasteItemId,
      'status': status,
      'claimed_by': claimedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'tracking_url': trackingUrl,
      'driver_name': driverName,
      'driver_phone': driverPhone,
    };
  }

  factory PickupStatus.fromMap(Map<String, dynamic> map) {
    return PickupStatus(
      id: map['id'] as int?,
      wasteItemId: map['waste_item_id'] as int,
      status: map['status'] as String,
      claimedBy: map['claimed_by'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
      trackingUrl: map['tracking_url'] as String?,
      driverName: map['driver_name'] as String?,
      driverPhone: map['driver_phone'] as String?,
    );
  }
}
