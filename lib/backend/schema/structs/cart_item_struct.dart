// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartItemStruct extends FFFirebaseStruct {
  CartItemStruct({
    String? barcode,
    String? productName,
    String? vendorId,
    String? deliveryAgentId,
    String? productId,
    double? sellingPrice,
    double? purchasePrice,
    String? subCategoryId,
    double? quantity,
    String? unit,
    String? productNameSecondary,
    double? incrementalQuantity,
    double? minimumQuantity,
    DateTime? addedTime,
    String? packageId,
    // selected cut type
    String? cutType,
    // selected cut's price
    double? cutPrice,
    // available cut options
    List? cutOptions,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _barcode = barcode,
        _productName = productName,
        _vendorId = vendorId,
        _deliveryAgentId = deliveryAgentId,
        _productId = productId,
        _purchasePrice = purchasePrice,
        _sellingPrice = sellingPrice,
        _subCategoryId = subCategoryId,
        _quantity = quantity,
        _unit = unit,
        _productNameSecondary = productNameSecondary,
        _incrementalQuantity = incrementalQuantity,
        _minimumQuantity = minimumQuantity,
        _addedTime = addedTime,
        _packageId = packageId,
        _cutType = cutType,
        super(firestoreUtilData);

  // "barcode" field.
  String? _barcode;
  String get barcode => _barcode ?? '';
  set barcode(String? val) => _barcode = val;
  bool hasBarcode() => _barcode != null;

  // "product_name" field.
  String? _productName;
  String get productName => _productName ?? '';
  set productName(String? val) => _productName = val;
  bool hasProductName() => _productName != null;

  String? _cutType;
  String? get cutType => _cutType;
  set cutType(String? val) => _cutType = val;
  bool hascutType() => _cutType != null;

  List? _cutOptions;
  List get cutOptions => _cutOptions ?? [];
  set cutOptions(List? val) => _cutOptions = val;
  bool hasCutOptions() => _cutOptions != null && _cutOptions!.isNotEmpty;

  // "vendor_id" field.
  String? _vendorId;
  String get vendorId => _vendorId ?? '';
  set vendorId(String? val) => _vendorId = val;
  bool hasVendorId() => _vendorId != null;

  // "delivery_agent_id" field.
  String? _deliveryAgentId;
  String get deliveryAgentId => _deliveryAgentId ?? '';
  set deliveryAgentId(String? val) => _deliveryAgentId = val;
  bool hasDeliveryAgentId() => _deliveryAgentId != null;

  // "product_id" field.
  String? _productId;
  String get productId => _productId ?? '';
  set productId(String? val) => _productId = val;
  bool hasProductId() => _productId != null;

  // "selling_price" field.
  double? _sellingPrice;
  double get sellingPrice => _sellingPrice ?? 0.0;
  set sellingPrice(double? val) => _sellingPrice = val;
  void incrementSellingPrice(double amount) =>
      _sellingPrice = sellingPrice + amount;
  bool hasSellingPrice() => _sellingPrice != null;

  // "purchase_price" field.
  double? _purchasePrice;
  double get purchasePrice => _purchasePrice ?? 0.0;
  set purchasePrice(double? val) => _purchasePrice = val;
  bool hasPurchasePrice() => _purchasePrice != null;

  // "sub_category_id" field.
  String? _subCategoryId;
  String get subCategoryId => _subCategoryId ?? '';
  set subCategoryId(String? val) => _subCategoryId = val;
  bool hasSubCategoryId() => _subCategoryId != null;

  // "quantity" field.
  double? _quantity;
  double get quantity => _quantity ?? 0.0;
  set quantity(double? val) => _quantity = val;
  void incrementQuantity(double amount) => _quantity = quantity + amount;
  bool hasQuantity() => _quantity != null;

  // "unit" field.
  String? _unit;
  String get unit => _unit ?? '';
  set unit(String? val) => _unit = val;
  bool hasUnit() => _unit != null;

  // "product_name_secondary" field.
  String? _productNameSecondary;
  String get productNameSecondary => _productNameSecondary ?? '';
  set productNameSecondary(String? val) => _productNameSecondary = val;
  bool hasProductNameSecondary() => _productNameSecondary != null;

  // "incremental_quantity" field.
  double? _incrementalQuantity;
  double get incrementalQuantity => _incrementalQuantity ?? 0.0;
  set incrementalQuantity(double? val) => _incrementalQuantity = val;
  void incrementIncrementalQuantity(double amount) =>
      _incrementalQuantity = incrementalQuantity + amount;
  bool hasIncrementalQuantity() => _incrementalQuantity != null;

  // "minimum_quantity" field.
  double? _minimumQuantity;
  double get minimumQuantity => _minimumQuantity ?? 0.0;
  set minimumQuantity(double? val) => _minimumQuantity = val;
  void incrementMinimumQuantity(double amount) =>
      _minimumQuantity = minimumQuantity + amount;
  bool hasMinimumQuantity() => _minimumQuantity != null;

  // "added_time" field.
  DateTime? _addedTime;
  DateTime? get addedTime => _addedTime;
  set addedTime(DateTime? val) => _addedTime = val;
  bool hasAddedTime() => _addedTime != null;

  // "package_id" field.
  String? _packageId;
  String get packageId => _packageId ?? '';
  set packageId(String? val) => _packageId = val;
  bool hasPackageId() => _packageId != null;

  // "cut_price" field.
  double? _cutPrice;
  double? get cutPrice => _cutPrice;
  set cutPrice(double? val) => _cutPrice = val;
  bool hasCutPrice() => _cutPrice != null;

  static CartItemStruct fromMap(Map<String, dynamic> data) => CartItemStruct(
        barcode: data['barcode'] as String?,
        productName: data['product_name'] as String?,
        vendorId: data['vendor_id'] as String?,
        deliveryAgentId: data['delivery_agent_id'] as String?,
        productId: data['product_id'] as String?,
        sellingPrice: castToType<double>(data['selling_price']),
        subCategoryId: data['sub_category_id'] as String?,
        quantity: castToType<double>(data['quantity']),
        purchasePrice: castToType<double>(data['purchase_price']),
        unit: data['unit'] as String?,
        productNameSecondary: data['product_name_secondary'] as String?,
        incrementalQuantity: castToType<double>(data['incremental_quantity']),
        minimumQuantity: castToType<double>(data['minimum_quantity']),
        addedTime: data['added_time'] as DateTime?,
        packageId: data['package_id'] as String?,
        cutType: data['cut_type'] as String?,
        cutOptions: List.from(data['cut_options'] ?? []),
      );

  static CartItemStruct? maybeFromMap(dynamic data) =>
      data is Map ? CartItemStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'barcode': _barcode,
        'product_name': _productName,
        'purchase_price': _purchasePrice,
        'vendor_id': _vendorId,
        'delivery_agent_id': _deliveryAgentId,
        'product_id': _productId,
        'selling_price': _sellingPrice,
        'sub_category_id': _subCategoryId,
        'quantity': _quantity,
        'unit': _unit,
        'product_name_secondary': _productNameSecondary,
        'incremental_quantity': _incrementalQuantity,
        'minimum_quantity': _minimumQuantity,
        'added_time': _addedTime,
        'package_id': _packageId,
        'cut_type': _cutType,
        'cut_options': _cutOptions,
        'cut_price': _cutPrice,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'barcode': serializeParam(
          _barcode,
          ParamType.String,
        ),
        'cut_type': serializeParam(
          _cutType,
          ParamType.String,
          false,
        ),
        'cut_price': serializeParam(
          _cutPrice,
          ParamType.double,
        ),
        'cut_options': serializeParam(
          _cutOptions,
          ParamType.List,
          true,
        ),
        'purchase_price': serializeParam(
          _purchasePrice,
          ParamType.double,
        ),
        'product_name': serializeParam(
          _productName,
          ParamType.String,
        ),
        'vendor_id': serializeParam(
          _vendorId,
          ParamType.String,
        ),
        'delivery_agent_id': serializeParam(
          _deliveryAgentId,
          ParamType.String,
        ),
        'product_id': serializeParam(
          _productId,
          ParamType.String,
        ),
        'selling_price': serializeParam(
          _sellingPrice,
          ParamType.double,
        ),
        'sub_category_id': serializeParam(
          _subCategoryId,
          ParamType.String,
        ),
        'quantity': serializeParam(
          _quantity,
          ParamType.double,
        ),
        'unit': serializeParam(
          _unit,
          ParamType.String,
        ),
        'product_name_secondary': serializeParam(
          _productNameSecondary,
          ParamType.String,
        ),
        'incremental_quantity': serializeParam(
          _incrementalQuantity,
          ParamType.double,
        ),
        'minimum_quantity': serializeParam(
          _minimumQuantity,
          ParamType.double,
        ),
        'added_time': serializeParam(
          _addedTime,
          ParamType.DateTime,
        ),
        'package_id': serializeParam(
          _packageId,
          ParamType.String,
        ),
      }.withoutNulls;

  static CartItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      CartItemStruct(
        barcode: deserializeParam(
          data['barcode'],
          ParamType.String,
          false,
        ),
        purchasePrice: deserializeParam(
          data['purchase_price'],
          ParamType.double,
          false,
        ),
        cutPrice: deserializeParam(
          data['cut_price'],
          ParamType.double,
          false,
        ),
        productName: deserializeParam(
          data['product_name'],
          ParamType.String,
          false,
        ),
        cutType: deserializeParam(
          data['cut_type'],
          ParamType.String,
          false,
        ),
        cutOptions: deserializeParam(
          data['cut_options'],
          ParamType.List,
          true,
        ),
        vendorId: deserializeParam(
          data['vendor_id'],
          ParamType.String,
          false,
        ),
        deliveryAgentId: deserializeParam(
          data['delivery_agent_id'],
          ParamType.String,
          false,
        ),
        productId: deserializeParam(
          data['product_id'],
          ParamType.String,
          false,
        ),
        sellingPrice: deserializeParam(
          data['selling_price'],
          ParamType.double,
          false,
        ),
        subCategoryId: deserializeParam(
          data['sub_category_id'],
          ParamType.String,
          false,
        ),
        quantity: deserializeParam(
          data['quantity'],
          ParamType.double,
          false,
        ),
        unit: deserializeParam(
          data['unit'],
          ParamType.String,
          false,
        ),
        productNameSecondary: deserializeParam(
          data['product_name_secondary'],
          ParamType.String,
          false,
        ),
        incrementalQuantity: deserializeParam(
          data['incremental_quantity'],
          ParamType.double,
          false,
        ),
        minimumQuantity: deserializeParam(
          data['minimum_quantity'],
          ParamType.double,
          false,
        ),
        addedTime: deserializeParam(
          data['added_time'],
          ParamType.DateTime,
          false,
        ),
        packageId: deserializeParam(
          data['package_id'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CartItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CartItemStruct &&
        barcode == other.barcode &&
        productName == other.productName &&
        vendorId == other.vendorId &&
        deliveryAgentId == other.deliveryAgentId &&
        cutType == other.cutType &&
        cutOptions == other.cutOptions &&
        productId == other.productId &&
        sellingPrice == other.sellingPrice &&
        cutPrice == other.cutPrice &&
        subCategoryId == other.subCategoryId &&
        purchasePrice == other.purchasePrice &&
        quantity == other.quantity &&
        unit == other.unit &&
        productNameSecondary == other.productNameSecondary &&
        incrementalQuantity == other.incrementalQuantity &&
        minimumQuantity == other.minimumQuantity &&
        addedTime == other.addedTime &&
        packageId == other.packageId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        barcode,
        productName,
        vendorId,
        deliveryAgentId,
        productId,
        purchasePrice,
        sellingPrice,
        subCategoryId,
        quantity,
        unit,
        cutPrice,
        cutType,
        cutOptions,
        productNameSecondary,
        incrementalQuantity,
        minimumQuantity,
        addedTime,
        packageId
      ]);
}

CartItemStruct createCartItemStruct({
  String? barcode,
  String? productName,
  String? vendorId,
  String? deliveryAgentId,
  String? productId,
  double? sellingPrice,
  double? purchasePrice,
  String? subCategoryId,
  double? quantity,
  String? cutType,
  List? cutOptions,
  String? unit,
  double? cutPrice,
  String? productNameSecondary,
  double? incrementalQuantity,
  double? minimumQuantity,
  DateTime? addedTime,
  String? packageId,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CartItemStruct(
      barcode: barcode,
      productName: productName,
      vendorId: vendorId,
      deliveryAgentId: deliveryAgentId,
      productId: productId,
      sellingPrice: sellingPrice,
      purchasePrice: purchasePrice,
      subCategoryId: subCategoryId,
      quantity: quantity,
      cutType: cutType,
      cutOptions: cutOptions,
      unit: unit,
      productNameSecondary: productNameSecondary,
      incrementalQuantity: incrementalQuantity,
      minimumQuantity: minimumQuantity,
      addedTime: addedTime,
      cutPrice: cutPrice,
      packageId: packageId,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CartItemStruct? updateCartItemStruct(
  CartItemStruct? cartItem, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cartItem
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCartItemStructData(
  Map<String, dynamic> firestoreData,
  CartItemStruct? cartItem,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cartItem == null) {
    return;
  }
  if (cartItem.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cartItem.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cartItemData = getCartItemFirestoreData(cartItem, forFieldValue);
  final nestedData = cartItemData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cartItem.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCartItemFirestoreData(
  CartItemStruct? cartItem, [
  bool forFieldValue = false,
]) {
  if (cartItem == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cartItem.toMap());

  // Add any Firestore field values
  cartItem.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCartItemListFirestoreData(
  List<CartItemStruct>? cartItems,
) =>
    cartItems?.map((e) {
      e._cutOptions = null;
      return getCartItemFirestoreData(e, true);
    }).toList() ??
    [];
