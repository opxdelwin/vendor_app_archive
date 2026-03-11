import 'package:flutter/material.dart';
import 'package:mysanji_shared/api_list_widgets.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/components/empty_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/orders_page/widgets/packed_order_item_tile.dart';
import 'package:mysanji_vendor_app/providers/vendor_provider.dart';

class DeliveredOrdersTab extends StatefulWidget {
  const DeliveredOrdersTab({super.key});

  @override
  State<DeliveredOrdersTab> createState() => _DeliveredOrdersTabState();
}

class _DeliveredOrdersTabState extends State<DeliveredOrdersTab> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ApiListView(
      loadingWidget: Center(
        child: SizedBox(
          width: 50.0,
          height: 50.0,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              FlutterFlowTheme.of(context).primary,
            ),
          ),
        ),
      ),
      emptyWidget: const Center(
        child: EmptyWidget(),
      ),
      errorBuilder: (error) => Center(
        child: Text('Error: $error'),
      ),
      filters: {
        'filter':
            'status==DELIVERED;vendorId==${VendorProvider.instance.currentVendor?.id}',
      },
      repository: Repositories.orderItems,
      itemBuilder: (context, item, index) {
        return PackedOrderItemTile(
          orderItem: item,
          canUpdateStatus: false,
        );
      },
    );
  }
}
