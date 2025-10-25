// CartItem class

import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';

class CartItem {
  final String productId;
  int quantity;
  final double? price; // Optional price at time of adding to cart

  CartItem({
    required this.productId,
    this.quantity = 1,
    this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        productId: json['productId'] ?? '',
        quantity: json['quantity'] ?? 1,
        price: json['price']?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'quantity': quantity,
        'price': price,
      };

  // Get quantity
  int getQuantity() => quantity;

  // Increment quantity with product constraints
  void incrementQuantity(int additionalQuantity, Product product) {
    // Consider minimum order quantity and increment
    double minQty = product.minimumOrderQuantity;
    double increment = product.quantityIncrement;

    int newQuantity = quantity + additionalQuantity;

    // Ensure minimum quantity
    if (newQuantity < minQty) {
      newQuantity = minQty.toInt();
    }

    // Ensure quantity follows increment rules
    if (increment > 1) {
      int remainder = (newQuantity - minQty.toInt()) % increment.toInt();
      if (remainder != 0) {
        newQuantity = newQuantity - remainder + increment.toInt();
      }
    }

    quantity = newQuantity;
  }
}
