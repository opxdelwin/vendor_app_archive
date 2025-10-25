import 'category/repo.dart';
import 'sub_category/repo.dart';
import 'delivery_agent/repo.dart';
import 'order/repo.dart';
import 'order_item/repo.dart';
import 'product/repo.dart';
import 'product_template/repo.dart';
import 'vendor/repo.dart';
import 'customer/repo.dart';
import 'address/repo.dart';
import 'suggested_delivery_route/repo.dart';

export 'order/class.dart';
export 'order_item/class.dart';
export 'delivery_agent/class.dart';
export 'category/class.dart';
export 'sub_category/class.dart';
export 'product/class.dart';
export 'product_template/class.dart';
export 'vendor/class.dart';
export 'cart/class.dart';
export 'customer/class.dart';
export 'address/class.dart';
export 'suggested_delivery_route/class.dart';

// Global repository instances (replace all Firebase backend calls)
class Repositories {
  static final vendors = VendorRepository();
  static final products = ProductRepository();
  static final productTemplates = ProductTemplateRepository();
  static final categories = CategoryRepository();
  static final subCategories = SubCategoryRepository();
  static final orders = OrderRepository();
  static final orderItems = OrderItemRepository();
  static final deliveryAgents = DeliveryAgentRepository();
  static final customers = CustomerRepository();
  static final addresses = AddressRepository();
  static final suggestedDeliveryRoutes = SuggestedDeliveryRouteRepository();
}
