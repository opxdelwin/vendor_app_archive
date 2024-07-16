import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';

class IconTextInfoWidget extends StatelessWidget {
  const IconTextInfoWidget({
    super.key,
    required this.text,
    required this.iconData,
    this.iconColor,
  });

  final String text;
  final IconData iconData;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.0,
      height: 29.6,
      padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 5.0, 0.0),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Icon(
            iconData,
            color: iconColor ?? FlutterFlowTheme.of(context).primaryText,
            size: 24.0,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 0.0, 0.0),
              child: Text(
                text,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Poppins',
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontSize: 14.0,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
