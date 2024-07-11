import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/product_page/product_page_model.dart';

class ProductFilterPopup extends StatefulWidget {
  const ProductFilterPopup({
    super.key,
    required this.model,
  });

  final ProductPageModel model;

  @override
  State<ProductFilterPopup> createState() => _ProductFilterPopupState();
}

class _ProductFilterPopupState extends State<ProductFilterPopup> {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    'Filter by Product Availability',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Switch.adaptive(
                    value: widget.model.switchValue ??= true,
                    onChanged: (newValue) async {
                      setState(() => widget.model.switchValue = newValue);
                    },
                    activeColor: FlutterFlowTheme.of(context).primary,
                    activeTrackColor: FlutterFlowTheme.of(context).accent1,
                    inactiveTrackColor: FlutterFlowTheme.of(context).alternate,
                    inactiveThumbColor:
                        FlutterFlowTheme.of(context).secondaryText,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
