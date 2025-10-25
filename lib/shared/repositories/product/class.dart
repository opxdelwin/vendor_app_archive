// Supporting classes
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/cut_options/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/product_price/class.dart';

class Product {
  final String id;
  final String name;
  final String? secondaryName;
  final String? description;
  final String? categoryId;
  final String? subCategoryId;
  final String? branchId;
  final String? vendorId;
  final double minimumOrderQuantity;
  final double quantityIncrement;
  final String? unitOfMeasure;
  final double weightPerUnit;
  final ProductPrice? pricing;
  final List<CutOption>? cutOptions;
  final String? productImageUrl;
  final bool isAvailable;
  final AdminData? adminData;

  Product({
    required this.id,
    required this.name,
    this.secondaryName,
    this.description,
    this.categoryId,
    this.subCategoryId,
    this.branchId,
    this.vendorId,
    required this.minimumOrderQuantity,
    required this.quantityIncrement,
    this.unitOfMeasure,
    required this.weightPerUnit,
    this.pricing,
    this.cutOptions,
    this.productImageUrl,
    required this.isAvailable,
    this.adminData,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        secondaryName: json['secondaryName'],
        description: json['description'],
        categoryId: json['category']?['id'],
        subCategoryId: json['subCategory']?['id'],
        branchId: json['branch']?['id'],
        vendorId: json['vendor']?['id'],
        minimumOrderQuantity: (json['minimumOrderQuantity'] ?? 0).toDouble(),
        quantityIncrement: (json['quantityIncrement'] ?? 0).toDouble(),
        unitOfMeasure: json['unitOfMeasure'],
        weightPerUnit: (json['weightPerUnit'] ?? 0).toDouble(),
        pricing: json['pricing'] != null
            ? ProductPrice.fromJson(json['pricing'])
            : null,
        cutOptions: json['cutOptions'] != null
            ? (json['cutOptions'] as List)
                .map((e) => CutOption.fromJson(e))
                .toList()
            : null,
        productImageUrl: json['productImageUrl'],
        isAvailable: json['isAvailable'] ?? true,
        adminData: json['adminData'] != null
            ? AdminData.fromJson(json['adminData'])
            : null,
      );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'id': id,
      'name': name,
      'secondaryName': secondaryName,
      'description': description,
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'branchId': branchId,
      'vendorId': vendorId,
      'minimumOrderQuantity': minimumOrderQuantity,
      'quantityIncrement': quantityIncrement,
      'unitOfMeasure': unitOfMeasure,
      'weightPerUnit': weightPerUnit,
      'pricing': pricing?.toJson(),
      'cutOptions': cutOptions?.map((e) => e.toJson()).toList(),
      'productImageUrl': productImageUrl,
      'isAvailable': isAvailable,
      'adminData': adminData?.toJson(),
    };
    // Remove null values
    data.removeWhere((key, value) => value == null);
    return data;
  }
}
