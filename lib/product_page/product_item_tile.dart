import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/components/product_status_update_widget.dart';
import 'package:mysanji_vendor_app/components/purchase_price_updater_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_widgets.dart';
import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';

class ProductItemTile extends StatefulWidget {
  const ProductItemTile({
    required this.record,
    this.showUpdateStatus = true,
    super.key,
  });

  final Product record;
  final bool showUpdateStatus;

  @override
  State<ProductItemTile> createState() => _ProductItemTileState();
}

class _ProductItemTileState extends State<ProductItemTile> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    widget.record.name,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          fontSize: 16.0,
                        ),
                  ),
                ),
                if (widget.record.isAvailable == true)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        0.0, 0.0, 10.0, 0.0),
                    child: Text(
                      'Available',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: const Color(0xFF068C1A),
                            fontSize: 16.0,
                          ),
                    ),
                  ),
                if (widget.record.isAvailable == false)
                  Text(
                    'Out Of Stock',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          color: const Color(0xFFFF0000),
                          fontSize: 16.0,
                        ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            PurchasePriceUpdaterWidget(
              key: widget.key,
              productDoc: widget.record,
            ),
            const SizedBox(height: 8),
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 10.0, 0.0),
              child: Visibility(
                visible: widget.showUpdateStatus,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FFButtonWidget(
                    onPressed: () async {
                      await showModalBottomSheet(
                        isScrollControlled: true,
                        enableDrag: false,
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: ProductStatusUpdateWidget(
                              productRef: widget.record.id,
                            ),
                          );
                        },
                      ).then((value) => safeSetState(() {}));
                    },
                    text: 'Update Status',
                    options: FFButtonOptions(
                      height: 40.0,
                      padding:
                          const EdgeInsetsDirectional.symmetric(horizontal: 16),
                      iconPadding: const EdgeInsetsDirectional.fromSTEB(
                          0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).secondary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                fontFamily: 'Poppins',
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 14.0,
                              ),
                      elevation: 0.0,
                      borderSide: const BorderSide(
                        color: Colors.transparent,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
