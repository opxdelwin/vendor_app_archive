import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mysanji_shared/repositories/journal_entry/class.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_shared/helpers/enums.dart';

class CashbookViewTile extends StatelessWidget {
  const CashbookViewTile({
    super.key,
    required this.journalEntry,
  });

  final JournalEntry journalEntry;

  @override
  Widget build(BuildContext context) {
    // Determine icon and color based on entry type
    FaIcon icon;
    Color iconColor;

    switch (journalEntry.entryType) {
      case JournalEntryType.CREDIT:
        icon = const FaIcon(
          FontAwesomeIcons.circleArrowDown,
          size: 30.0,
        );
        iconColor = FlutterFlowTheme.of(context).success;
        break;
      case JournalEntryType.DEBIT:
        icon = const FaIcon(
          FontAwesomeIcons.circleArrowUp,
          size: 30.0,
        );
        iconColor = FlutterFlowTheme.of(context).error;
        break;
    }

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(10.0, 16.0, 10.0, 0.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x1A000000),
              offset: Offset(0.0, 2.0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row with icon and IDs
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: 60.0,
                    height: 60.0,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: IconTheme(
                        data: IconThemeData(color: iconColor),
                        child: icon,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                'Entry #${journalEntry.displayId.maybeHandleOverflow(
                                  maxChars: 11,
                                  fromEnd: true,
                                )}',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Poppins',
                                      fontSize: 18.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 4.0),
                            InkWell(
                              onTap: () async {
                                await Clipboard.setData(
                                  ClipboardData(text: journalEntry.displayId),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text(
                                        'Entry ID copied to clipboard'),
                                    duration: const Duration(seconds: 2),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).success,
                                  ),
                                );
                              },
                              child: Icon(
                                Icons.copy,
                                size: 16.0,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2.0),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                'Journal ID: ${journalEntry.journalId.maybeHandleOverflow(
                                  maxChars: 6,
                                  fromEnd: true,
                                )}',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.0,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 4.0),
                            InkWell(
                              onTap: () async {
                                await Clipboard.setData(
                                  ClipboardData(text: journalEntry.journalId),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text(
                                        'Journal ID copied to clipboard'),
                                    duration: const Duration(seconds: 2),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).success,
                                  ),
                                );
                              },
                              child: Icon(
                                Icons.copy,
                                size: 16.0,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Amount
                  Text(
                    formatNumber(
                      journalEntry.amount,
                      formatType: FormatType.decimal,
                      decimalType: DecimalType.automatic,
                      currency: '₹ ',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color:
                              journalEntry.entryType == JournalEntryType.CREDIT
                                  ? FlutterFlowTheme.of(context).success
                                  : FlutterFlowTheme.of(context).error,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              // Divider
              Divider(
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).alternate,
              ),
              const SizedBox(height: 8.0),
              // Account and Entry Type row
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Account',
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                fontFamily: 'Poppins',
                                fontSize: 12.0,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          journalEntry.account,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 14.0,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        12.0, 6.0, 12.0, 6.0),
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      journalEntry.entryType.name,
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            fontFamily: 'Poppins',
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                            color: iconColor,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              // Date
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    Icons.access_time,
                    color: FlutterFlowTheme.of(context).secondaryText,
                    size: 16.0,
                  ),
                  const SizedBox(width: 6.0),
                  Text(
                    DateFormat('d/M/y').add_jm().format(journalEntry.createdAt),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          fontSize: 13.0,
                          color: FlutterFlowTheme.of(context).secondaryText,
                        ),
                  ),
                ],
              ),
              // Dimensions section (if available)
              if (journalEntry.dimensions.isNotEmpty) ...[
                const SizedBox(height: 12.0),
                Text(
                  'Dimensions',
                  style: FlutterFlowTheme.of(context).labelSmall.override(
                        fontFamily: 'Poppins',
                        fontSize: 12.0,
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                ),
                const SizedBox(height: 6.0),
                ...journalEntry.dimensions.map((dimension) => Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          0.0, 2.0, 0.0, 2.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                8.0, 4.0, 8.0, 4.0),
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent3,
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: Text(
                              dimension.dimensionType.name,
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.0,
                                    color:
                                        FlutterFlowTheme.of(context).tertiary,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Expanded(
                            child: Text(
                              dimension.entityName ?? dimension.entityId,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    fontSize: 13.0,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
              // Metadata (if not empty)
              if (journalEntry.metadata.isNotEmpty) ...[
                const SizedBox(height: 12.0),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsetsDirectional.fromSTEB(
                      10.0, 8.0, 10.0, 8.0),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).accent4,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Metadata',
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: 'Poppins',
                              fontSize: 11.0,
                              color: FlutterFlowTheme.of(context).secondaryText,
                            ),
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        journalEntry.metadata,
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              fontFamily: 'Poppins',
                              fontSize: 12.0,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
