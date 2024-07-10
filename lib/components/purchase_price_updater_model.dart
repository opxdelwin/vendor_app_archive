import 'package:mysanji_vendor_app/backend/backend.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'purchase_price_updater_widget.dart' show PurchasePriceUpdaterWidget;
import 'package:flutter/material.dart';

class PurchasePriceUpdaterModel
    extends FlutterFlowModel<PurchasePriceUpdaterWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for purchasePrice widget.
  TextEditingController? purchasePriceController;
  String? Function(BuildContext, String?)? purchasePriceControllerValidator;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    purchasePriceController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.

  Future<bool> updateProductPrice(BuildContext context) async {
    if (purchasePriceController.text == '') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Not Valid Input',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).accent1,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
      return false;
    } else {
      await widget.productDoc!.reference.update(createProductsRecordData(
        purchasePrice: double.tryParse(purchasePriceController.text),
      ));
      return true;
    }
  }
}
