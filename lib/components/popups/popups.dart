import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/cash_book/cash_book_widget.dart';
import 'package:mysanji_vendor_app/components/popups/cashbook_filter/cashbook_filter_popup.dart';

class VendorAppPopups {
  static openCashbookFilterPopup(BuildContext context, CashBookModel model) {
    showModalBottomSheet(
      context: context,
      builder: (context) => CashbookFilterPopup(
        model: model,
      ),
    );
  }
}
