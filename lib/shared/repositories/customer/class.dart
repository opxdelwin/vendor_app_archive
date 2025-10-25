// Customer class
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/wallet/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/contact_options/class.dart';

class Customer {
  final String? id;
  final String? authUserId;
  final String? name;
  final ContactOptions? contactOptions;
  final String? defaultBranchId;
  final Set<String>? addressIds;
  final String? defaultAddressId;
  final Wallet? wallet;
  // Use this field to track if the customer has completed the sign-up process.
  // Customer needs to fill out their details and add at least one address to be considered signed up.
  final bool signUpCompleted;
  final AdminData? adminData;

  Customer({
    this.id,
    this.authUserId,
    this.name,
    this.contactOptions,
    this.defaultBranchId,
    this.addressIds,
    this.defaultAddressId,
    this.wallet,
    this.signUpCompleted = false,
    this.adminData,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json['id'],
        authUserId: json['authUserId'],
        name: json['name'],
        contactOptions: json['contactOptions'] != null
            ? ContactOptions.fromJson(json['contactOptions'])
            : null,
        defaultBranchId: json['defaultBranchId'],
        addressIds: json['addressIds'] != null
            ? Set<String>.from(json['addressIds'])
            : null,
        defaultAddressId: json['defaultAddressId'],
        wallet: json['wallet'] != null ? Wallet.fromJson(json['wallet']) : null,
        signUpCompleted: json['signUpCompleted'] ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'authUserId': authUserId,
        'name': name,
        'contactOptions': contactOptions?.toJson(),
        'defaultBranchId': defaultBranchId,
        'addressIds': addressIds?.toList(),
        'defaultAddressId': defaultAddressId,
        'wallet': wallet?.toJson(),
        'signUpCompleted': signUpCompleted,
      };

  // Helper method to add an address (similar to Java's addAddress method)
  Customer addAddress(String addressId, String branchId,
      {bool isDefault = false}) {
    final updatedAddressIds = Set<String>.from(addressIds ?? {});
    updatedAddressIds.add(addressId);

    // Set default address and branch if not already set or if the new address is marked as default
    final newDefaultAddressId =
        isDefault || defaultAddressId == null ? addressId : defaultAddressId;
    final newDefaultBranchId =
        isDefault || defaultBranchId == null ? branchId : defaultBranchId;

    return Customer(
      id: id,
      authUserId: authUserId,
      name: name,
      contactOptions: contactOptions,
      defaultBranchId: newDefaultBranchId,
      addressIds: updatedAddressIds,
      defaultAddressId: newDefaultAddressId,
      wallet: wallet,
      signUpCompleted: signUpCompleted,
      adminData: adminData,
    );
  }
}
