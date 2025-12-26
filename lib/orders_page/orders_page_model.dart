import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_shared/repositories/order_item/class.dart';
import 'package:mysanji_shared/repositories/repositories.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'orders_page_widget.dart' show OrdersPageWidget;
import 'package:flutter/material.dart';

class OrdersPageModel extends FlutterFlowModel<OrdersPageWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  // datetime for orders searchQuery
  late DateTime lower;
  late DateTime upper;

  // listeners
  late List<Function> listeners;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {
    listeners = [];
    resetDateTime();
  }

  void resetDateTime() {
    final now = DateTime.now();
    lower = DateTime(now.year, now.month, now.day, 0, 0, 0);
    upper = DateTime(now.year, now.month, now.day, 23, 59, 59);
    notifyListeners();
  }

  void addListener(Function fn) {
    listeners.add(fn);
  }

  void notifyListeners() {
    for (var listener in listeners) {
      listener.call();
    }
  }

  @override
  void dispose() {
    unfocusNode.dispose();
    tabBarController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.

  static Future<void> markOrderItemAsPacked({
    required OrderItem orderItem,
    required BuildContext context,
  }) async {
    try {
      // Update the order item status to 'PACKED' using the repository
      await Repositories.orderItems.updateOrderItem(
        orderItem.id,
        {
          'status': 'PACKED',
          'packedTime': DateTime.now().toIso8601String(),
        },
      );

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Status Updated',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryBtnText,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: const Color(0xFF068C1A),
        ),
      );
    } catch (e) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error updating status: $e',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryBtnText,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
    }
  }
}
