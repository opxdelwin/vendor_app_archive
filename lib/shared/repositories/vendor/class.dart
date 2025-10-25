// Clean data models (replace the messy Firebase record classes)
import 'package:mysanji_vendor_app/shared/repositories/repositories.dart';

import '../contact_options/class.dart';
import '../wallet/class.dart';
import '../admin_data/class.dart';

class Vendor {
  final String id;
  final String firebaseAuthUserId;
  final String name;
  final ContactOptions contactOptions;
  final String branchId;
  final Address address;
  final List<String> productIds;
  final Wallet wallet;
  final AdminData adminData;

  Vendor({
    required this.id,
    required this.firebaseAuthUserId,
    required this.name,
    required this.contactOptions,
    required this.branchId,
    required this.address,
    required this.productIds,
    required this.wallet,
    required this.adminData,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'] ?? '',
      firebaseAuthUserId: json['firebaseAuthUserId'] ?? '',
      name: json['name'] ?? '',
      contactOptions: json['contactOptions'] != null
          ? ContactOptions.fromJson(json['contactOptions'])
          : ContactOptions(),
      branchId: json['branchId'] ?? '',
      address: Address.fromJson(json['address']),
      productIds: List<String>.from(json['productIds'] ?? []),
      wallet: json['wallet'] != null
          ? Wallet.fromJson(json['wallet'])
          : Wallet(balance: 0),
      adminData: json['adminData'] != null
          ? AdminData.fromJson(json['adminData'])
          : AdminData(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'firebaseAuthUserId': firebaseAuthUserId,
        'name': name,
        'contactOptions': contactOptions.toJson(),
        'branchId': branchId,
        'address': address.toJson(),
        'productIds': productIds,
        'wallet': wallet.toJson(),
      };
}
