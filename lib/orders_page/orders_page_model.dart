import 'package:easy_debounce/easy_debounce.dart';
import 'package:mysanji_vendor_app/backend/api_requests/api_calls.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'orders_page_widget.dart' show OrdersPageWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class OrdersPageModel extends FlutterFlowModel<OrdersPageWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, PackagesRecord>?
      listViewPagingController2;
  Query? listViewPagingQuery2;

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

    listViewPagingController2?.dispose();
  }

  static Future<void> syncPakcages({required String orderId}) async {
    await SyncPackageStatus.call(
      branchCode: FFAppState().branchRef!.id,
      orderId: orderId,
    );
    return;
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.

  static Future<void> markPackageAsPacked({
    required PackagesRecord record,
    required BuildContext context,
  }) async {
    await record.reference.update(createPackagesRecordData(
      status: 'packed',
      packedTime: getCurrentTimestamp,
    ));

    EasyDebounce.debounce(
      'delayed-autoSync:${record.orderId}',
      const Duration(seconds: 5),
      () => syncPakcages(orderId: record.orderId),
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
    return;
  }
}
