import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_shared/repositories/repositories.dart';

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
    }

    final purchasePrice = double.tryParse(purchasePriceController.text);
    if (purchasePrice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid price format',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).accent1,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
      return false;
    }

    try {
      final product = widget.product;
      if (product == null) {
        throw Exception('No product selected');
      }

      // Create updated pricing object
      final updatedPricing = {
        'pricing': {
          'purchase': purchasePrice,
          'mrp': product.pricing?.mrp ?? 0,
          'margin': product.pricing?.margin ?? 0,
          'marginType': product.pricing?.marginType ?? 'FLAT',
        }
      };

      // Update the product using the repository
      await Repositories.products.updateProduct(
        productId: product.id,
        updates: updatedPricing,
      );

      return true;
    } catch (e) {
      if (!context.mounted) {
        return false;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error updating price: $e',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).accent1,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
      return false;
    }
  }
}
