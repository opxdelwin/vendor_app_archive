import 'package:flutter/material.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/components/empty_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_vendor_app/orders_page/widgets/packed_order_item_tile.dart';
import 'package:mysanji_vendor_app/providers/vendor_provider.dart';

class AssignedOrdersTab extends StatefulWidget {
  const AssignedOrdersTab({super.key});

  @override
  State<AssignedOrdersTab> createState() => _AssignedOrdersTabState();
}

class _AssignedOrdersTabState extends State<AssignedOrdersTab>
    with AutomaticKeepAliveClientMixin {
  late Future<Map<String, List<OrderItem>>> _groupedFuture;

  @override
  bool get wantKeepAlive => false;

  @override
  void initState() {
    super.initState();
    _groupedFuture = _fetchGrouped();
  }

  Future<Map<String, List<OrderItem>>> _fetchGrouped() async {
    final vendorId = VendorProvider.instance.currentVendor?.id ?? '';
    final items = await Repositories.orderItems.getOrderItems(
      filter: 'status==PACKED;vendorId==$vendorId',
      paginationRequested: false,
    );
    final grouped = <String, List<OrderItem>>{};
    for (final item in items) {
      final agentId = item.deliveryAgentId.isEmpty ? 'Unassigned' : item.deliveryAgentId;
      grouped.putIfAbsent(agentId, () => []).add(item);
    }
    return grouped;
  }

  void _refresh() {
    setState(() {
      _groupedFuture = _fetchGrouped();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<Map<String, List<OrderItem>>>(
      future: _groupedFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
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
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final grouped = snapshot.data ?? {};
        if (grouped.isEmpty) {
          return const Center(child: EmptyWidget());
        }
        return RefreshIndicator(
          onRefresh: () async => _refresh(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 16.0),
            children: grouped.entries.map((entry) {
              final agentLabel = entry.key == 'Unassigned'
                  ? 'Unassigned'
                  : 'Agent: ${entry.key.maybeHandleOverflow(maxChars: 10, replacement: '...', fromEnd: true)}';
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        16.0, 16.0, 16.0, 8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.delivery_dining,
                          size: 18.0,
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          agentLabel,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                color: FlutterFlowTheme.of(context).primary,
                              ),
                        ),
                        const SizedBox(width: 8.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 2.0),
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondary,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Text(
                            '${entry.value.length}',
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...entry.value.map(
                    (item) => PackedOrderItemTile(
                      orderItem: item,
                      canUpdateStatus: false,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
