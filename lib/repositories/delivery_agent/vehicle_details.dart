class VehicleDetails {
  final double maxCapacityInKg;
  final String? drivingLicenseImageUrl;
  final String? idCardImageUrl;
  final String vehicleNumberPlate;
  final String vehicleType;
  final String? aadhaarNumber;
  final String? drivingLicenseNumber;

  VehicleDetails({
    required this.maxCapacityInKg,
    this.drivingLicenseImageUrl,
    this.idCardImageUrl,
    required this.vehicleNumberPlate,
    required this.vehicleType,
    this.aadhaarNumber,
    this.drivingLicenseNumber,
  });

  factory VehicleDetails.fromJson(Map<String, dynamic> json) => VehicleDetails(
        maxCapacityInKg:
            (json['max_capacity_in_kg'] ?? json['maxCapacityInKg'] ?? 0)
                .toDouble(),
        drivingLicenseImageUrl:
            json['driving_license_image_url'] ?? json['drivingLicenseImageUrl'],
        idCardImageUrl: json['id_card_image_url'] ?? json['idCardImageUrl'],
        vehicleNumberPlate:
            json['vehicle_number_plate'] ?? json['vehicleNumberPlate'] ?? '',
        vehicleType: json['vehicle_type'] ?? json['vehicleType'] ?? '',
        aadhaarNumber: json['aadhaar_number'] ?? json['aadhaarNumber'],
        drivingLicenseNumber:
            json['driving_license_number'] ?? json['drivingLicenseNumber'],
      );

  Map<String, dynamic> toJson() => {
        'max_capacity_in_kg': maxCapacityInKg,
        'driving_license_image_url': drivingLicenseImageUrl,
        'id_card_image_url': idCardImageUrl,
        'vehicle_number_plate': vehicleNumberPlate,
        'vehicle_type': vehicleType,
        'aadhaar_number': aadhaarNumber,
        'driving_license_number': drivingLicenseNumber,
      };

  VehicleDetails copyWith({
    double? maxCapacityInKg,
    String? drivingLicenseImageUrl,
    String? idCardImageUrl,
    String? vehicleNumberPlate,
    String? vehicleType,
    String? aadhaarNumber,
    String? drivingLicenseNumber,
  }) {
    return VehicleDetails(
      maxCapacityInKg: maxCapacityInKg ?? this.maxCapacityInKg,
      drivingLicenseImageUrl:
          drivingLicenseImageUrl ?? this.drivingLicenseImageUrl,
      idCardImageUrl: idCardImageUrl ?? this.idCardImageUrl,
      vehicleNumberPlate: vehicleNumberPlate ?? this.vehicleNumberPlate,
      vehicleType: vehicleType ?? this.vehicleType,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      drivingLicenseNumber: drivingLicenseNumber ?? this.drivingLicenseNumber,
    );
  }
}
