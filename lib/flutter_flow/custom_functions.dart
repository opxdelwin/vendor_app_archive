import '/backend/backend.dart';

int? newCustomFunction(DateTime? timestamp) {
  // firebase Timestamp to epoch timestamp converter
  if (timestamp != null) {
    return ((timestamp.millisecondsSinceEpoch).floor());
  } else {
    return null;
  }
}

List<ConsoldatedPackageStruct> newCustomFunction2(
    List<PackagesRecord> listOfPackages) {
  // return list of products with combined quantity
  List<ConsoldatedPackageStruct> consolidatedList = [];

  for (PackagesRecord package in listOfPackages) {
    bool found = false;
    for (ConsoldatedPackageStruct consolidatedPackage in consolidatedList) {
      if (consolidatedPackage.productName == package.productName) {
        consolidatedPackage.quantity += package.quantity;
        found = true;
        break;
      }
    }
    if (!found) {
      consolidatedList.add(ConsoldatedPackageStruct(
          productName: package.productName,
          productId: package.productId,
          quantity: package.quantity,
          unit: package.unit));
    }
  }

  return consolidatedList;
}

double returnGrandTotalOfPackages({
  required List<PackagesRecord> packagelist,
  bool isPurchasePrice = false,
}) {
  // use the quantity and price give grand total
  double grandTotal = 0.0;
  for (PackagesRecord package in packagelist) {
    if (package.status == 'canceled') {
      continue;
    }
    double? basePrice =
        isPurchasePrice ? package.purchasePrice : package.sellingPrice;
    grandTotal +=
        ((basePrice ?? 0) + (package.cutPrice ?? 0)) * (package.quantity);
  }
  return grandTotal;
}
