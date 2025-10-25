import 'dart:convert';
import 'package:mysanji_vendor_app/shared/repositories/admin_data/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/cart/cart_item.dart';
import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';

class Cart {
  final String
      customerId; // Reference to the customer id and this is the document id
  final Map<String, CartItem> items;
  final AdminData? adminData;

  Cart({
    required this.customerId,
    Map<String, CartItem>? items,
    this.adminData,
  }) : items = items ?? {};

  factory Cart.fromJson(Map<String, dynamic> json) {
    final itemsMap = json['items'] as Map<String, dynamic>? ?? {};
    return Cart(
      customerId: json['customerId'] ?? json['_id'] ?? '',
      items:
          itemsMap.map((key, value) => MapEntry(key, CartItem.fromJson(value))),
      adminData: json['adminData'] != null
          ? AdminData.fromJson(json['adminData'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'customerId': customerId,
        'items': items.map((key, value) => MapEntry(key, value.toJson())),
        'adminData': adminData?.toJson(),
      };

  String serialize() => jsonEncode(toJson());

  static Cart fromSerializable(String serializedData) {
    if (serializedData.isEmpty || serializedData == '{}') {
      return Cart(customerId: '');
    }
    return Cart.fromJson(jsonDecode(serializedData));
  }

  // Calculate total cart value using selling prices
  double get totalValue {
    return items.values.fold(0.0, (sum, item) {
      // Assuming we can get product price, but for now using item's price or 0
      return sum + ((item.price ?? 0.0) * item.quantity);
    });
  }

  // Get total number of items in cart
  int get itemCount => items.length;

  // Check if cart is empty
  bool get isEmpty => items.isEmpty;

  // Check if cart is not empty
  bool get isNotEmpty => items.isNotEmpty;

  // Add or update cart item
  void addOrUpdateCartItem(CartItem newCartItem, Product product) {
    if (items.containsKey(product.id)) {
      CartItem oldCartItem = items[product.id]!;
      oldCartItem.incrementQuantity(newCartItem.quantity, product);
      items[product.id] = oldCartItem;
    } else {
      items[product.id] = newCartItem;
    }
  }

  // Remove cart item
  void removeCartItem(String productId) {
    items.remove(productId);
  }

  // Get cart item
  CartItem? getCartItem(String productId) {
    return items[productId];
  }

  // Delete all cart items
  void deleteAllCartItems() {
    items.clear();
  }

  // Get items as list
  List<CartItem> getItems() {
    return items.values.toList();
  }

  // Clear all items (alias for deleteAllCartItems)
  void clear() {
    items.clear();
  }
}
