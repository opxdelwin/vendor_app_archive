class CutOption {
  final String name;
  final double price;
  final bool isAvailable;

  CutOption({
    required this.name,
    required this.price,
    this.isAvailable = true,
  });

  factory CutOption.fromJson(Map<String, dynamic> json) => CutOption(
        name: json['name'] ?? '',
        price: json['price']?.toDouble() ?? 0.0,
        isAvailable: json['isAvailable'] ?? true,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'price': price,
        'isAvailable': isAvailable,
      };
}
