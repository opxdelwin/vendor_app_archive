import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _tempFromDate = prefs.containsKey('ff_tempFromDate')
          ? DateTime.fromMillisecondsSinceEpoch(
              prefs.getInt('ff_tempFromDate')!)
          : _tempFromDate;
    });
    _safeInit(() {
      _tempToDate = prefs.containsKey('ff_tempToDate')
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt('ff_tempToDate')!)
          : _tempToDate;
    });
    _safeInit(() {
      _tempCartItem = prefs
              .getStringList('ff_tempCartItem')
              ?.map((x) {
                try {
                  return Product.fromJson(jsonDecode(x));
                } catch (e) {
                  Logger.e("Can't decode persisted product. Error: $e.");
                  return null;
                }
              })
              .whereType<Product>()
              .toList() ??
          _tempCartItem;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_tempCart')) {
        try {
          final serializedData = prefs.getString('ff_tempCart') ?? '{}';
          if (serializedData != '{}' && serializedData.isNotEmpty) {
            _tempCart = Product.fromJson(jsonDecode(serializedData));
          }
        } catch (e) {
          Logger.e("Can't decode persisted current product. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String branchId = '';

  DateTime? _tempFromDate;
  DateTime? get tempFromDate => _tempFromDate;
  set tempFromDate(DateTime? value) {
    _tempFromDate = value;
    value != null
        ? prefs.setInt('ff_tempFromDate', value.millisecondsSinceEpoch)
        : prefs.remove('ff_tempFromDate');
  }

  DateTime? _tempToDate;
  DateTime? get tempToDate => _tempToDate;
  set tempToDate(DateTime? value) {
    _tempToDate = value;
    value != null
        ? prefs.setInt('ff_tempToDate', value.millisecondsSinceEpoch)
        : prefs.remove('ff_tempToDate');
  }

  String tempProductName = '';

  String tempProductId = '';

  DateTime? tempDateTime;

  String tempCustomerName = '';

  String tempCustomerId = '';

  String tempCustomerPhoneNumber = '';

  List<Product> _tempCartItem = [];
  List<Product> get tempCartItem => _tempCartItem;
  set tempCartItem(List<Product> value) {
    _tempCartItem = value;
    prefs.setStringList(
        'ff_tempCartItem', value.map((x) => jsonEncode(x.toJson())).toList());
  }

  void addToTempCartItem(Product value) {
    _tempCartItem.add(value);
    prefs.setStringList('ff_tempCartItem',
        _tempCartItem.map((x) => jsonEncode(x.toJson())).toList());
  }

  void removeFromTempCartItem(Product value) {
    _tempCartItem.remove(value);
    prefs.setStringList('ff_tempCartItem',
        _tempCartItem.map((x) => jsonEncode(x.toJson())).toList());
  }

  void removeAtIndexFromTempCartItem(int index) {
    _tempCartItem.removeAt(index);
    prefs.setStringList('ff_tempCartItem',
        _tempCartItem.map((x) => jsonEncode(x.toJson())).toList());
  }

  void updateTempCartItemAtIndex(
    int index,
    Product Function(Product) updateFn,
  ) {
    _tempCartItem[index] = updateFn(_tempCartItem[index]);
    prefs.setStringList('ff_tempCartItem',
        _tempCartItem.map((x) => jsonEncode(x.toJson())).toList());
  }

  void insertAtIndexInTempCartItem(int index, Product value) {
    _tempCartItem.insert(index, value);
    prefs.setStringList('ff_tempCartItem',
        _tempCartItem.map((x) => jsonEncode(x.toJson())).toList());
  }

  Product? _tempCart;
  Product? get tempCart => _tempCart;
  set tempCart(Product? value) {
    _tempCart = value;
    if (value != null) {
      prefs.setString('ff_tempCart', jsonEncode(value.toJson()));
    } else {
      prefs.remove('ff_tempCart');
    }
  }

  void updateTempCartStruct(Function(Product?) updateFn) {
    updateFn(_tempCart);
    if (_tempCart != null) {
      prefs.setString('ff_tempCart', jsonEncode(_tempCart!.toJson()));
    }
  }

  String _tempCustomerAddress = '';
  String get tempCustomerAddress => _tempCustomerAddress;
  set tempCustomerAddress(String value) {
    _tempCustomerAddress = value;
  }

  String _tempSubCategoryId = '';
  String get tempSubCategoryId => _tempSubCategoryId;
  set tempSubCategoryId(String value) {
    _tempSubCategoryId = value;
  }

  bool _tempShowIf = false;
  bool get tempShowIf => _tempShowIf;
  set tempShowIf(bool value) {
    _tempShowIf = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}
