import 'package:mysanji_vendor_app/shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';

class CartRepository extends BaseRepository<Cart> {
  @override
  String get endpoint => throw UnimplementedError();

  @override
  Cart fromJson(Map<String, dynamic> json) {
    return Cart.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Cart item) {
    return item.toJson();
  }
}
