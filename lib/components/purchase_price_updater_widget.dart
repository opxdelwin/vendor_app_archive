import 'package:easy_debounce/easy_debounce.dart';
import 'package:mysanji_shared/app_state.dart';
import 'package:mysanji_shared/repositories/product/class.dart';

import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'purchase_price_updater_model.dart';
export 'purchase_price_updater_model.dart';

class PurchasePriceUpdaterWidget extends StatefulWidget {
  const PurchasePriceUpdaterWidget({
    super.key,
    required this.product,
  });

  final Product? product;

  @override
  State<PurchasePriceUpdaterWidget> createState() =>
      _PurchasePriceUpdaterWidgetState();
}

class _PurchasePriceUpdaterWidgetState
    extends State<PurchasePriceUpdaterWidget> {
  late PurchasePriceUpdaterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PurchasePriceUpdaterModel());

    _model.purchasePriceController ??= TextEditingController(
        text: widget.product?.pricing?.purchase.toString() ?? '');

    WidgetsBinding.instance
        .addPostFrameCallback((_) => mounted ? setState(() {}) : () {});
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  Future<void> updatePrice({
    required bool waitBeforeTrigger,
  }) async {
    EasyDebounce.debounce(
      widget.product?.id ?? 'unknown',
      waitBeforeTrigger ? const Duration(seconds: 8) : Duration.zero,
      () async {
        final didChange = await _model.updateProductPrice(context);

        if (!didChange || !mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Purchase Value Updated ${waitBeforeTrigger ? 'Automatically ' : ''}',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: const Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).secondary,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).lineColor,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _model.purchasePriceController,
                obscureText: false,
                onChanged: (_) => updatePrice(
                  waitBeforeTrigger: true,
                ),
                decoration: InputDecoration(
                  hintText: 'Products Document',
                  hintStyle: FlutterFlowTheme.of(context).bodySmall,
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0x00000000),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.0),
                      topRight: Radius.circular(4.0),
                    ),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0x00000000),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.0),
                      topRight: Radius.circular(4.0),
                    ),
                  ),
                  errorBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0x00000000),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.0),
                      topRight: Radius.circular(4.0),
                    ),
                  ),
                  focusedErrorBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0x00000000),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.0),
                      topRight: Radius.circular(4.0),
                    ),
                  ),
                ),
                style: FlutterFlowTheme.of(context).bodyMedium,
                validator: _model.purchasePriceControllerValidator
                    .asValidator(context),
              ),
            ),
            FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              borderWidth: 1.0,
              buttonSize: 60.0,
              icon: Icon(
                Icons.upload_file,
                color: FlutterFlowTheme.of(context).secondary,
                size: 30.0,
              ),
              onPressed: () => updatePrice(
                waitBeforeTrigger: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
