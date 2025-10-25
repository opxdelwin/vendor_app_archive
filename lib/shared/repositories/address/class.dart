// Address class
class Address {
  final String id;
  final String address;
  final String longitude;
  final String latitude;
  final String zipCode;
  final bool isDefault;

  Address({
    required this.id,
    required this.address,
    required this.longitude,
    required this.latitude,
    required this.zipCode,
    this.isDefault = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json['id'] ?? json['_id'] ?? '',
        address: json['address'] ?? '',
        longitude: json['longitude'] ?? '',
        latitude: json['latitude'] ?? '',
        zipCode: json['zipCode'] ?? '',
        isDefault: json['isDefault'] ?? false,
      );

  Map<String, dynamic> toJson() => {
        'address': address,
        'longitude': longitude,
        'latitude': latitude,
        'zipCode': zipCode,
        'isDefault': isDefault,
      };

  Address copyWith({
    String? address,
    String? longitude,
    String? latitude,
    String? zipCode,
    bool? isDefault,
  }) {
    return Address(
      id: id,
      address: address ?? this.address,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      zipCode: zipCode ?? this.zipCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  // Helper methods to match Spring Boot functionality
  double? getLatitudeAsDouble() {
    return double.tryParse(latitude);
  }

  double? getLongitudeAsDouble() {
    return double.tryParse(longitude);
  }
}
