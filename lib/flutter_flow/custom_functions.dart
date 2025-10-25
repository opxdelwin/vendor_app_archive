import 'package:mysanji_vendor_app/shared/repositories/order/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/order_item/class.dart';

int? newCustomFunction(DateTime? timestamp) {
  // firebase Timestamp to epoch timestamp converter
  if (timestamp != null) {
    return ((timestamp.millisecondsSinceEpoch).floor());
  } else {
    return null;
  }
}

// List<ConsoldatedPackageStruct> newCustomFunction2(
//     List<PackagesRecord> listOfPackages) {
//   // return list of products with combined quantity
//   List<ConsoldatedPackageStruct> consolidatedList = [];

//   for (PackagesRecord package in listOfPackages) {
//     bool found = false;
//     for (ConsoldatedPackageStruct consolidatedPackage in consolidatedList) {
//       if (consolidatedPackage.productName == package.productName) {
//         consolidatedPackage.quantity += package.quantity;
//         found = true;
//         break;
//       }
//     }
//     if (!found) {
//       consolidatedList.add(ConsoldatedPackageStruct(
//           productName: package.productName,
//           productId: package.productId,
//           quantity: package.quantity,
//           unit: package.unit));
//     }
//   }

//   return consolidatedList;
// }

double returnGrandTotalOfPackages({
  required List<OrderItem> packagelist,
  bool isPurchasePrice = false,
}) {
  // use the quantity and price give grand total
  double grandTotal = 0.0;
  for (OrderItem package in packagelist) {
    if (package.status == OrderStatus.CANCELLED) {
      continue;
    }
    double? basePrice = isPurchasePrice
        ? package.product.pricing?.purchase
        : package.product.pricing?.selling;
    grandTotal += ((basePrice ?? 0) + (package.cutOption?.price ?? 0)) *
        (package.quantity);
  }
  return grandTotal;
}
