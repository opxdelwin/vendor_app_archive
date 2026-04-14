import 'package:mysanji_vendor_app/providers/vendor_provider.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cash_book_widget.dart' show CashBookWidget;
import 'package:flutter/material.dart';
import 'package:mysanji_shared/helpers/enums.dart';

class CashBookModel extends FlutterFlowModel<CashBookWidget> {
  JournalEntryType? selectedEntryType;
  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState(BuildContext context) {
    // Default to current month
    final now = DateTime.now();
    startDate = DateTime(now.year, now.month, 1);
    endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
  }

  @override
  void dispose() {}

  void setEntryTypeFilter(JournalEntryType? type) {
    selectedEntryType = type;
  }

  void setDateRange(DateTime? start, DateTime? end) {
    startDate = start;
    endDate = end;
  }

  void resetToCurrentMonth() {
    final now = DateTime.now();
    startDate = DateTime(now.year, now.month, 1);
    endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
  }

  Map<String, String> get filters {
    final filterMap = <String, String>{};
    final currentVendor = VendorProvider.instance.currentVendor;

    String sqlFilter =
        'dimensions.dimensionType==VENDOR;dimensions.entityId==${currentVendor!.id}';

    filterMap['filter'] = sqlFilter;

    return filterMap;
  }

  String get filterSummary {
    final parts = <String>[];

    if (selectedEntryType != null) {
      parts.add(selectedEntryType.toString().split('.').last);
    }

    if (startDate != null && endDate != null) {
      parts.add(
        '${DateFormat('MMM d').format(startDate!)} - ${DateFormat('MMM d, y').format(endDate!)}',
      );
    }

    return parts.isEmpty ? 'All' : parts.join(' • ');
  }
}
