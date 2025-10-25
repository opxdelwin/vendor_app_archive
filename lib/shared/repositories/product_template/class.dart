import 'package:mysanji_vendor_app/shared/helpers/enums.dart';
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/cut_options/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/product_price/class.dart';

class ProductTemplate {
  final String id;
  final String name;
  final String? secondaryName;
  final String? description;
  final double minimumOrderQuantity;
  final ProductPrice? pricing;
  final UnitOfMeasure? unitOfMeasure;
  final List<CutOption>? cutOptions;
  final String? productImageUrl;
  final AdminData? adminData;

  ProductTemplate({
    required this.id,
    required this.name,
    this.secondaryName,
    this.description,
    required this.minimumOrderQuantity,
    this.pricing,
    this.unitOfMeasure,
    this.cutOptions,
    this.productImageUrl,
    this.adminData,
  });

  factory ProductTemplate.fromJson(Map<String, dynamic> json) =>
      ProductTemplate(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        secondaryName: json['secondaryName'],
        description: json['description'],
        minimumOrderQuantity: (json['minimumOrderQuantity'] ?? 0).toDouble(),
        pricing: json['pricing'] != null
            ? ProductPrice.fromJson(json['pricing'])
            : null,
        unitOfMeasure: json['unitOfMeasure'] != null
            ? UnitOfMeasure.values.firstWhere(
                (e) => e.name == json['unitOfMeasure'],
                orElse: () => UnitOfMeasure.PCS,
              )
            : null,
        cutOptions: json['cutOptions'] != null
            ? (json['cutOptions'] as List)
                .map((e) => CutOption.fromJson(e))
                .toList()
            : null,
        productImageUrl: json['productImageUrl'],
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
      'minimumOrderQuantity': minimumOrderQuantity,
      'pricing': pricing?.toJson(),
      'unitOfMeasure': unitOfMeasure?.name,
      'cutOptions': cutOptions?.map((e) => e.toJson()).toList(),
      'productImageUrl': productImageUrl,
      'adminData': adminData?.toJson(),
    };
    // Remove null values
    data.removeWhere((key, value) => value == null);
    return data;
  }

  ProductTemplate copyWith({
    String? id,
    String? name,
    String? secondaryName,
    String? description,
    double? minimumOrderQuantity,
    ProductPrice? pricing,
    UnitOfMeasure? unitOfMeasure,
    List<CutOption>? cutOptions,
    String? productImageUrl,
    AdminData? adminData,
  }) {
    return ProductTemplate(
      id: id ?? this.id,
      name: name ?? this.name,
      secondaryName: secondaryName ?? this.secondaryName,
      description: description ?? this.description,
      minimumOrderQuantity: minimumOrderQuantity ?? this.minimumOrderQuantity,
      pricing: pricing ?? this.pricing,
      unitOfMeasure: unitOfMeasure ?? this.unitOfMeasure,
      cutOptions: cutOptions ?? this.cutOptions,
      productImageUrl: productImageUrl ?? this.productImageUrl,
      adminData: adminData ?? this.adminData,
    );
  }

  @override
  String toString() {
    return 'ProductTemplate{id: $id, name: $name, secondaryName: $secondaryName, description: $description, minimumOrderQuantity: $minimumOrderQuantity, pricing: $pricing, unitOfMeasure: $unitOfMeasure, cutOptions: $cutOptions, productImageUrl: $productImageUrl, adminData: $adminData}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductTemplate &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          secondaryName == other.secondaryName &&
          description == other.description &&
          minimumOrderQuantity == other.minimumOrderQuantity &&
          pricing == other.pricing &&
          unitOfMeasure == other.unitOfMeasure &&
          cutOptions == other.cutOptions &&
          productImageUrl == other.productImageUrl &&
          adminData == other.adminData;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      secondaryName.hashCode ^
      description.hashCode ^
      minimumOrderQuantity.hashCode ^
      pricing.hashCode ^
      unitOfMeasure.hashCode ^
      cutOptions.hashCode ^
      productImageUrl.hashCode ^
      adminData.hashCode;
}
