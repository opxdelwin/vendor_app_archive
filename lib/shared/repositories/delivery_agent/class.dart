import 'package:mysanji_vendor_app/shared/repositories/contact_options/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/delivery_agent/vehicle_details.dart';
import 'package:mysanji_vendor_app/shared/repositories/wallet/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/address/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';

class DeliveryAgent {
  final String id;
  final String authUserId;
  final String name;
  final ContactOptions contactOptions;
  final String branchId;
  final bool isAvailable;
  final VehicleDetails vehicleDetails;
  final Wallet wallet;
  final Address address;
  final AdminData? adminData;

  DeliveryAgent({
    required this.id,
    required this.authUserId,
    required this.name,
    required this.contactOptions,
    required this.branchId,
    required this.isAvailable,
    required this.vehicleDetails,
    required this.wallet,
    required this.address,
    this.adminData,
  });

  factory DeliveryAgent.fromJson(Map<String, dynamic> json) {
    return DeliveryAgent(
      id: json['id'] ?? json['_id'] ?? '',
      authUserId: json['auth_user_id'] ?? json['authUserId'] ?? '',
      name: json['name'] ?? '',
      contactOptions: ContactOptions.fromJson(
        json['contact_options'] ?? json['contactOptions'] ?? {},
      ),
      branchId: json['branch_id'] ?? json['branchId'] ?? '',
      isAvailable: json['is_available'] ?? json['isAvailable'] ?? true,
      vehicleDetails: VehicleDetails.fromJson(
        json['vehicle_details'] ?? json['vehicleDetails'] ?? {},
      ),
      wallet: Wallet.fromJson(json['wallet'] ?? {}),
      address: Address.fromJson(json['address'] ?? {}),
      adminData: json['admin_data'] != null
          ? AdminData.fromJson(json['admin_data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'auth_user_id': authUserId,
        'contact_options': contactOptions.toJson(),
        'branch_id': branchId,
        'is_available': isAvailable,
        'vehicle_details': vehicleDetails.toJson(),
        'wallet': wallet.toJson(),
        'address': address.toJson(),
      };

  // Create request payload (matches Spring Boot CreateDeliveryAgentRequest)
  Map<String, dynamic> toCreateRequest() => {
        'name': name,
        'authUserId': authUserId,
        'contactOptions': {
          'email': contactOptions.email,
          'phone': contactOptions.phone,
        },
        'branchId': branchId,
        'isAvailable': isAvailable,
        'vehicleDetails': {
          'maxCapacityInKg': vehicleDetails.maxCapacityInKg,
          'drivingLicenseImageUrl': vehicleDetails.drivingLicenseImageUrl,
          'idCardImageUrl': vehicleDetails.idCardImageUrl,
          'vehicleNumberPlate': vehicleDetails.vehicleNumberPlate,
          'vehicleType': vehicleDetails.vehicleType,
        },
        'wallet': wallet.toJson(),
        'address': address.toJson(),
      };

  // Copy with method for updates
  DeliveryAgent copyWith({
    String? id,
    String? authUserId,
    String? name,
    ContactOptions? contactOptions,
    String? branchId,
    bool? isAvailable,
    VehicleDetails? vehicleDetails,
    Wallet? wallet,
    Address? address,
    AdminData? adminData,
  }) {
    return DeliveryAgent(
      id: id ?? this.id,
      authUserId: authUserId ?? this.authUserId,
      name: name ?? this.name,
      contactOptions: contactOptions ?? this.contactOptions,
      branchId: branchId ?? this.branchId,
      isAvailable: isAvailable ?? this.isAvailable,
      vehicleDetails: vehicleDetails ?? this.vehicleDetails,
      wallet: wallet ?? this.wallet,
      address: address ?? this.address,
      adminData: adminData ?? this.adminData,
    );
  }
}
