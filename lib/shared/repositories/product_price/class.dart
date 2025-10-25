class ProductPrice {
  final double purchase;
  final double mrp;
  final double margin;
  final String marginType;
  double get selling {
    if (marginType == 'FLAT') {
      return purchase + margin;
    } else if (marginType == 'PERCENTAGE') {
      return purchase + (purchase * margin / 100);
    } else {
      throw ArgumentError('Invalid margin type: $marginType');
    }
  }

  ProductPrice({
    required this.purchase,
    required this.mrp,
    required this.margin,
    required this.marginType,
  });

  factory ProductPrice.fromJson(Map<String, dynamic> json) => ProductPrice(
        purchase: (json['purchase'] ?? 0).toDouble(),
        mrp: (json['mrp'] ?? 0).toDouble(),
        margin: (json['margin'] ?? 0).toDouble(),
        marginType: json['marginType'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'purchase': purchase,
        'mrp': mrp,
        'margin': margin,
        'marginType': marginType,
        'selling': selling,
      };
}
