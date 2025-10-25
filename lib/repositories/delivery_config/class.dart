// DeliveryConfig class
class DeliveryConfig {
  final double maxDeliveryTime;
  final double payPerKm;
  final double commissionPercentage;

  DeliveryConfig({
    required this.maxDeliveryTime,
    required this.payPerKm,
    required this.commissionPercentage,
  });

  factory DeliveryConfig.fromJson(Map<String, dynamic> json) => DeliveryConfig(
        maxDeliveryTime: (json['maxDeliveryTime'] ?? 0).toDouble(),
        payPerKm: (json['payPerKm'] ?? 0).toDouble(),
        commissionPercentage: (json['commissionPercentage'] ?? 0).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'maxDeliveryTime': maxDeliveryTime,
        'payPerKm': payPerKm,
        'commissionPercentage': commissionPercentage,
      };
}
