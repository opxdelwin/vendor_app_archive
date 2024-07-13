import 'package:flutter/widgets.dart';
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

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    unfocusNode.dispose();
    tabBarController?.dispose();

    listViewPagingController2?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.

  static Future<void> markPackageAsPacked({
    required DocumentReference ref,
    required BuildContext context,
  }) async {
    await ref.update(createPackagesRecordData(
      status: 'packed',
      packedTime: getCurrentTimestamp,
    ));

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
