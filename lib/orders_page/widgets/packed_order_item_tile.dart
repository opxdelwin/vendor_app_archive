import 'package:flutter/material.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/components/update_quantity_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_icon_button.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';

class PackedOrderItemTile extends StatefulWidget {
  const PackedOrderItemTile({
    super.key,
    required this.orderItem,
    this.canUpdateStatus = false,
  });

  final OrderItem orderItem;
  final bool canUpdateStatus;

  @override
  State<PackedOrderItemTile> createState() => _PackedOrderItemTileState();
}

class _PackedOrderItemTileState extends State<PackedOrderItemTile> {
  bool _isUpdating = false;

  String _getNextStatus() {
    switch (widget.orderItem.status.toString()) {
      case 'OrderStatus.NEW':
        return 'PACKED';
      case 'OrderStatus.PACKED':
        return 'DELIVERED';
      default:
        return 'PACKED';
    }
  }

  Future<void> _updateToNextStatus() async {
    if (_isUpdating) return;

    setState(() {
      _isUpdating = true;
    });

    try {
      final nextStatus = _getNextStatus();
      await Repositories.orderItems.updateStatus(
        itemIds: [widget.orderItem.id],
        status: nextStatus,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Status updated to $nextStatus',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryBtnText,
            ),
          ),
          duration: const Duration(milliseconds: 3000),
          backgroundColor: const Color(0xFF068C1A),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update status: $e',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryBtnText,
            ),
          ),
          duration: const Duration(milliseconds: 3000),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUpdating = false;
        });
      }
    }
  }

  Future<void> _showUpdateQuantityDialog() async {
    await showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: false,
      context: context,
      builder: (context) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Padding(
            padding: MediaQuery.viewInsetsOf(context),
            child: UpdateQuantityWidget(
              quantity: widget.orderItem.quantity,
              orderItem: widget.orderItem,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 10.0),
      child: Container(
        width: 100.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          16.0, 0.0, 8.0, 0.0),
                      child: Text(
                        widget.orderItem.product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Poppins',
                              color: FlutterFlowTheme.of(context).primary,
                              fontSize: 16.0,
                            ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        0.0, 0.0, 16.0, 0.0),
                    child: Text(
                      '${widget.orderItem.quantity}  ${widget.orderItem.product.unitOfMeasure ?? "unit"}',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: FlutterFlowTheme.of(context).primary,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    widget.orderItem.displayId.maybeHandleOverflow(
                      maxChars: 12,
                      replacement: '...',
                      fromEnd: true,
                    ),
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Poppins',
                          fontSize: 12.0,
                        ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondary,
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: Text(
                      widget.orderItem.cutOption?.name ?? "No Cut",
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Poppins',
                            fontSize: 12.0,
                          ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          16.0, 0.0, 8.0, 0.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time_outlined,
                            size: 16.0,
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                          const SizedBox(width: 4.0),
                          Expanded(
                            child: Text(
                              widget.orderItem.adminData?.createdAt != null
                                  ? dateTimeFormat('d MMM, y  h:mm a',
                                      widget.orderItem.adminData!.createdAt!)
                                  : 'N/A',
                              style: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .override(
                                    fontFamily: 'Poppins',
                                    fontSize: 12.0,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        0.0, 0.0, 16.0, 0.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.receipt_outlined,
                          size: 16.0,
                          color: FlutterFlowTheme.of(context).secondaryText,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          "#${widget.orderItem.orderId.maybeHandleOverflow(
                            maxChars: 6,
                            replacement: '',
                          )}",
                          style:
                              FlutterFlowTheme.of(context).bodySmall.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 12.0,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Action buttons row
            Padding(
              padding:
                  const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FlutterFlowIconButton(
                    borderColor: FlutterFlowTheme.of(context).primary,
                    borderRadius: 8.0,
                    borderWidth: 1.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).accent1,
                    icon: Icon(
                      Icons.edit,
                      color: FlutterFlowTheme.of(context).primary,
                      size: 20.0,
                    ),
                    onPressed: _showUpdateQuantityDialog,
                  ),
                  const SizedBox(width: 8.0),
                  FlutterFlowIconButton(
                    borderColor: FlutterFlowTheme.of(context).primary,
                    borderRadius: 8.0,
                    borderWidth: 1.0,
                    buttonSize: 40.0,
                    fillColor: FlutterFlowTheme.of(context).primary,
                    disabledColor: FlutterFlowTheme.of(context).secondaryText,
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 20.0,
                    ),
                    onPressed: (_isUpdating || !widget.canUpdateStatus)
                        ? null
                        : _updateToNextStatus,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
