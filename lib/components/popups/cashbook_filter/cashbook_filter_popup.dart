import 'package:flutter/material.dart';
import 'package:mysanji_shared/helpers/enums.dart';
import 'package:mysanji_vendor_app/cash_book/cash_book_widget.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';

class CashbookFilterPopup extends StatelessWidget {
  const CashbookFilterPopup({
    super.key,
    required this.model,
  });

  final CashBookModel model;

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setModalState) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter Options',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),
              // Entry Type Filter
              Text(
                'Entry Type',
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12.0),
              Wrap(
                spacing: 8.0,
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: model.selectedEntryType == null,
                    onSelected: (selected) {
                      setModalState(() {
                        model.setEntryTypeFilter(null);
                      });
                    },
                    selectedColor:
                        FlutterFlowTheme.of(context).primary.withOpacity(0.2),
                    backgroundColor:
                        FlutterFlowTheme.of(context).secondaryBackground,
                    labelStyle: TextStyle(
                      color: model.selectedEntryType == null
                          ? FlutterFlowTheme.of(context).primary
                          : FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                  ChoiceChip(
                    label: const Text('Credit'),
                    selected:
                        model.selectedEntryType == JournalEntryType.CREDIT,
                    onSelected: (selected) {
                      setModalState(() {
                        model.setEntryTypeFilter(
                          selected ? JournalEntryType.CREDIT : null,
                        );
                      });
                    },
                    selectedColor:
                        FlutterFlowTheme.of(context).success.withOpacity(0.2),
                    backgroundColor:
                        FlutterFlowTheme.of(context).secondaryBackground,
                    labelStyle: TextStyle(
                      color: model.selectedEntryType == JournalEntryType.CREDIT
                          ? FlutterFlowTheme.of(context).success
                          : FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                  ChoiceChip(
                    label: const Text('Debit'),
                    selected: model.selectedEntryType == JournalEntryType.DEBIT,
                    onSelected: (selected) {
                      setModalState(() {
                        model.setEntryTypeFilter(
                          selected ? JournalEntryType.DEBIT : null,
                        );
                      });
                    },
                    selectedColor:
                        FlutterFlowTheme.of(context).error.withOpacity(0.2),
                    backgroundColor:
                        FlutterFlowTheme.of(context).secondaryBackground,
                    labelStyle: TextStyle(
                      color: model.selectedEntryType == JournalEntryType.DEBIT
                          ? FlutterFlowTheme.of(context).error
                          : FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),
              // Date Range Filter
              Text(
                'Date Range',
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12.0),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: model.startDate ?? DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setModalState(() {
                            model.setDateRange(
                              DateTime(picked.year, picked.month, picked.day),
                              model.endDate,
                            );
                          });
                        }
                      },
                      icon: const Icon(Icons.calendar_today, size: 18.0),
                      label: Text(
                        model.startDate != null
                            ? DateFormat('MMM d, y').format(model.startDate!)
                            : 'Start Date',
                        style: const TextStyle(fontSize: 14.0),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Icon(Icons.arrow_forward, size: 20.0),
                  ),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: model.endDate ?? DateTime.now(),
                          firstDate: model.startDate ?? DateTime(2020),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setModalState(() {
                            model.setDateRange(
                              model.startDate,
                              DateTime(picked.year, picked.month, picked.day,
                                  23, 59, 59),
                            );
                          });
                        }
                      },
                      icon: const Icon(Icons.calendar_today, size: 18.0),
                      label: Text(
                        model.endDate != null
                            ? DateFormat('MMM d, y').format(model.endDate!)
                            : 'End Date',
                        style: const TextStyle(fontSize: 14.0),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              TextButton.icon(
                onPressed: () {
                  setModalState(() {
                    model.resetToCurrentMonth();
                  });
                },
                icon: const Icon(Icons.refresh, size: 18.0),
                label: const Text('Reset to Current Month'),
              ),
              const Spacer(),
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        model.setEntryTypeFilter(model.selectedEntryType);
                        model.setDateRange(model.startDate, model.endDate);
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FlutterFlowTheme.of(context).primary,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                      ),
                      child: const Text(
                        'Apply',
                        style: TextStyle(color: Colors.white),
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
  }
}
