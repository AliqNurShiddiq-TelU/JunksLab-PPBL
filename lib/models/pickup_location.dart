class PickupLocation {
  final int? id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String phoneNumber;
  final String operationalStart; // Format: "HH:mm" (e.g., "08:00")
  final String operationalEnd;   // Format: "HH:mm" (e.g., "17:00")
  final bool isActive;

  PickupLocation({
    this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phoneNumber,
    required this.operationalStart,
    required this.operationalEnd,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'phone_number': phoneNumber,
      'operational_start': operationalStart,
      'operational_end': operationalEnd,
      'is_active': isActive ? 1 : 0,
    };
  }

  factory PickupLocation.fromMap(Map<String, dynamic> map) {
    return PickupLocation(
      id: map['id'] as int?,
      name: map['name'] as String,
      address: map['address'] as String,
      latitude: map['latitude'] as double,
      longitude: map['longitude'] as double,
      phoneNumber: map['phone_number'] as String,
      operationalStart: map['operational_start'] as String,
      operationalEnd: map['operational_end'] as String,
      isActive: (map['is_active'] as int) == 1,
    );
  }
}
