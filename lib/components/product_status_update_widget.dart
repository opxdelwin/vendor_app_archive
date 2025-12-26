import 'package:mysanji_shared/app_state.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'product_status_update_model.dart';
export 'product_status_update_model.dart';

class ProductStatusUpdateWidget extends StatefulWidget {
  const ProductStatusUpdateWidget({
    super.key,
    this.product,
    this.returnValue = false,
  });

  final Product? product;
  final bool returnValue;

  @override
  State<ProductStatusUpdateWidget> createState() =>
      _ProductStatusUpdateWidgetState();
}

class _ProductStatusUpdateWidgetState extends State<ProductStatusUpdateWidget> {
  late ProductStatusUpdateModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductStatusUpdateModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      height: 270.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: const [
          BoxShadow(
            blurRadius: 5.0,
            color: Color(0x3B1D2429),
            offset: Offset(0.0, -3.0),
          )
        ],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            FFButtonWidget(
              onPressed: () async {
                if (widget.returnValue) {
                  Navigator.pop(context, true);
                  return;
                }

                if (widget.product == null) {
                  Navigator.pop(context);
                  return;
                }

                try {
                  await Repositories.products.updateProduct(
                    productId: widget.product!.id,
                    updates: {'isAvailable': true},
                  );

                  if (!context.mounted) {
                    return;
                  }
                  Navigator.pop(context);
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
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Failed to update status: $e',
                        style: TextStyle(
                          color: FlutterFlowTheme.of(context).primaryBtnText,
                        ),
                      ),
                      duration: const Duration(milliseconds: 4000),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              text: 'Available',
              options: FFButtonOptions(
                width: double.infinity,
                height: 60.0,
                padding:
                    const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding:
                    const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: const Color(0xFF068C1A),
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                      fontFamily: 'Poppins',
                      color: FlutterFlowTheme.of(context).primaryBtnText,
                    ),
                elevation: 2.0,
                borderSide: const BorderSide(
                  color: Colors.transparent,
                  width: 1.0,
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
              child: FFButtonWidget(
                onPressed: () async {
                  if (widget.returnValue) {
                    Navigator.pop(context, false);
                    return;
                  }

                  if (widget.product == null) {
                    Navigator.pop(context);
                    return;
                  }

                  try {
                    await Repositories.products.updateProduct(
                      productId: widget.product!.id,
                      updates: {'isAvailable': false},
                    );

                    if (!context.mounted) {
                      return;
                    }
                    Navigator.pop(context);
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
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Failed to update status: $e',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryBtnText,
                          ),
                        ),
                        duration: const Duration(milliseconds: 4000),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                text: 'Out of Stock',
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 60.0,
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconPadding:
                      const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).secondary,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily: 'Poppins',
                        color: FlutterFlowTheme.of(context).primaryText,
                      ),
                  elevation: 2.0,
                  borderSide: const BorderSide(
                    color: Colors.transparent,
                    width: 1.0,
                  ),
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
              child: FFButtonWidget(
                onPressed: () async {
                  Navigator.pop(context);
                },
                text: 'Cancel',
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 60.0,
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconPadding:
                      const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).primaryBtnText,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily: 'Lexend Deca',
                        color: const Color(0xFFFF0000),
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                      ),
                  elevation: 1.0,
                  borderSide: const BorderSide(
                    color: Color(0xFFFF0000),
                    width: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
