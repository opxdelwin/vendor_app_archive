import '/flutter_flow/flutter_flow_util.dart';
import 'update_quantity_widget.dart' show UpdateQuantityWidget;
import 'package:flutter/material.dart';

class UpdateQuantityModel extends FlutterFlowModel<UpdateQuantityWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for quantity widget.
  FocusNode? quantityFocusNode;
  TextEditingController? quantityController;
  String? Function(BuildContext, String?)? quantityControllerValidator;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    quantityFocusNode?.dispose();
    quantityController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.
}
