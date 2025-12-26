import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mysanji_shared/auth/base_auth_user_provider.dart';
import 'package:mysanji_shared/repositories/order_item/class.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/components/empty_widget.dart';
import 'package:mysanji_vendor_app/components/update_quantity_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_icon_button.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_widgets.dart';
import 'package:mysanji_vendor_app/orders_page/orders_page_model.dart';
import 'package:mysanji_vendor_app/orders_page/widgets/icon_text_info_widget.dart';

class PendingOrderTab extends StatefulWidget {
  const PendingOrderTab({super.key});

  @override
  State<PendingOrderTab> createState() => _PendingOrderTabState();
}

class _PendingOrderTabState extends State<PendingOrderTab> {
  List<OrderItem> _orderItems = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final userId = currentUser?.uid;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      // Fetch order items with PENDING or PROCESSING status for current vendor
      final response = await Repositories.orderItems.getOrderItems(userId);

      if (response.success && response.data != null) {
        final items = (response.data as List? ?? [])
            .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
            .where((item) => item.status == OrderStatus.NEW)
            .toList();

        if (mounted) {
          setState(() {
            _orderItems = items;
            _isLoading = false;
          });
        }
      } else {
        throw Exception(response.error ?? 'Failed to load orders');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(
        child: SizedBox(
          width: 50.0,
          height: 50.0,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              FlutterFlowTheme.of(context).primary,
            ),
          ),
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: $_error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadOrders,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_orderItems.isEmpty) {
      return const Center(
        child: EmptyWidget(),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadOrders,
      child: ListView.builder(
        padding: const EdgeInsetsDirectional.fromSTEB(0, 16, 0, 0),
        itemCount: _orderItems.length,
        itemBuilder: (context, index) {
          final orderItem = _orderItems[index];

          return Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0, 16.0, 16.0),
            child: Container(
              width: 100.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          0.0, 0.0, 0.0, 10.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  orderItem.product.name,
                                  maxLines: 2,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Poppins',
                                        fontSize: 16.0,
                                      ),
                                ),
                                if (orderItem.cutOption != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    orderItem.cutOption?.name ?? "No Cut Type",
                                    maxLines: 2,
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          fontFamily: 'Poppins',
                                          fontSize: 14.0,
                                        ),
                                  ),
                                ]
                              ],
                            ),
                          ),
                          FlutterFlowIconButton(
                            borderColor: Colors.transparent,
                            borderRadius: 30.0,
                            borderWidth: 1.0,
                            buttonSize: 60.0,
                            icon: FaIcon(
                              FontAwesomeIcons.balanceScale,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 30.0,
                            ),
                            onPressed: () async {
                              await showModalBottomSheet(
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                enableDrag: false,
                                context: context,
                                builder: (context) {
                                  return Padding(
                                    padding: MediaQuery.viewInsetsOf(context),
                                    child: UpdateQuantityWidget(
                                      quantity: orderItem.quantity,
                                      orderItem: orderItem,
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 5.0, 0.0),
                          child: Text(
                            orderItem.quantity.toString(),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  fontSize: 18.0,
                                ),
                          ),
                        ),
                        Text(
                          orderItem.product.unitOfMeasure ?? 'unit',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 16.0,
                                  ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          0.0, 8.0, 0.0, 15.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: IconTextInfoWidget(
                              iconData: Icons.shopping_bag,
                              text: orderItem.displayId.maybeHandleOverflow(
                                maxChars: 12,
                                fromEnd: true,
                              ),
                            ),
                          ),
                          Expanded(
                            child: IconTextInfoWidget(
                              text: orderItem.orderId
                                  .maybeHandleOverflow(maxChars: 6),
                              iconData: Icons.event_note_sharp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          0.0, 0.0, 0.0, 15.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: IconTextInfoWidget(
                              iconData: Icons.access_time_outlined,
                              text: orderItem.adminData?.createdAt != null
                                  ? dateTimeFormat('d MMM, y  h:mm a',
                                      orderItem.adminData!.createdAt!)
                                  : 'N/A',
                            ),
                          ),
                          Expanded(
                            child: IconTextInfoWidget(
                              iconData: Icons.delivery_dining,
                              text: orderItem.deliveryAgentId
                                  .maybeHandleOverflow(maxChars: 6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FFButtonWidget(
                          onPressed: () {
                            // Report functionality would require additional API endpoints
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('Report functionality coming soon'),
                              ),
                            );
                          },
                          text: 'Report Issue',
                          options: FFButtonOptions(
                            width: 130.0,
                            height: 40.0,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primaryBtnText,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Poppins',
                                  color: const Color(0xFFFF0000),
                                  fontSize: 14.0,
                                ),
                            elevation: 0.0,
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        Expanded(
                          child: FFButtonWidget(
                            onPressed: () async {
                              await OrdersPageModel.markOrderItemAsPacked(
                                orderItem: orderItem,
                                context: context,
                              );
                              // Reload the list after marking as packed
                              _loadOrders();
                            },
                            text: 'Packed',
                            icon: const Icon(
                              Icons.thumb_up,
                              size: 15.0,
                            ),
                            options: FFButtonOptions(
                              width: 130.0,
                              height: 50.0,
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).secondary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontSize: 14.0,
                                  ),
                              elevation: 2.0,
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                                width: 0.0,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
