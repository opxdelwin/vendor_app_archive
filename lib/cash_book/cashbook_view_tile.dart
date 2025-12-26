// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:mysanji_vendor_app/backend/schema/cash_book_record.dart';
// import 'package:mysanji_vendor_app/components/package_details/package_details_widget.dart';
// import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_icon_button.dart';
// import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
// import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';

// class CashbookViewTile extends StatelessWidget {
//   const CashbookViewTile({
//     super.key,
//     required this.cashBookRecord,
//     this.isCheckout = false,
//     this.isReversal = false,
//   });

//   final CashBookRecord cashBookRecord;
//   final bool isCheckout;
//   final bool isReversal;

//   @override
//   Widget build(BuildContext context) {
//     FaIcon icon;

//     if (isCheckout) {
//       icon = FaIcon(
//         FontAwesomeIcons.moneyBillTransfer,
//         color: FlutterFlowTheme.of(context).success,
//         size: 30.0,
//       );
//     } else if (isReversal) {
//       icon = FaIcon(
//         Icons.rotate_left_outlined,
//         color: FlutterFlowTheme.of(context).tertiary,
//         size: 30.0,
//       );
//     } else {
//       icon = FaIcon(
//         FontAwesomeIcons.arrowCircleRight,
//         color: FlutterFlowTheme.of(context).secondary,
//         size: 30.0,
//       );
//     }

//     return Padding(
//       padding: const EdgeInsetsDirectional.fromSTEB(10.0, 16.0, 10.0, 0.0),
//       child: Container(
//         width: 100.0,
//         // height: 133.8,
//         decoration: BoxDecoration(
//           color: FlutterFlowTheme.of(context).secondaryBackground,
//           borderRadius: BorderRadius.circular(10.0),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             FlutterFlowIconButton(
//               borderColor: Colors.transparent,
//               borderRadius: 30.0,
//               borderWidth: 1.0,
//               buttonSize: 60.0,
//               icon: icon,
//               onPressed: null,
//             ),
//             Expanded(
//               child: Column(
//                 mainAxisSize: MainAxisSize.max,
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Txn #${cashBookRecord.transactionId.maybeHandleOverflow(maxChars: 6, replacement: '')}',
//                             style: FlutterFlowTheme.of(context)
//                                 .bodyMedium
//                                 .override(
//                                   fontFamily: 'Poppins',
//                                   fontSize: 18.0,
//                                 ),
//                           ),
//                           if (!isCheckout && !isReversal) ...[
//                             Text(
//                               'Order #${cashBookRecord.orderId.maybeHandleOverflow(maxChars: 6, replacement: '')}',
//                               style: FlutterFlowTheme.of(context)
//                                   .bodyMedium
//                                   .override(
//                                     fontFamily: 'Poppins',
//                                     fontSize: 14.0,
//                                   ),
//                             ),
//                           ],
//                         ],
//                       ),
//                       const Spacer(),
//                       if (!isCheckout && !isReversal) ...[
//                         FlutterFlowIconButton(
//                           icon: const Icon(Icons.remove_red_eye_sharp),
//                           onPressed: () async {
//                             return showModalBottomSheet(
//                               context: context,
//                               builder: (context) => PackageDetailsWidget(
//                                 orderId: cashBookRecord.orderId,
//                                 key: ValueKey(cashBookRecord.orderId),
//                               ),
//                             );
//                           },
//                           fillColor: FlutterFlowTheme.of(context).secondary,
//                           buttonSize: 40,
//                           borderColor: FlutterFlowTheme.of(context).secondary,
//                           borderRadius: 40,
//                         ),
//                         const SizedBox(width: 8),
//                       ]
//                     ],
//                   ),
//                   Padding(
//                     padding: const EdgeInsetsDirectional.fromSTEB(
//                         0.0, 10.0, 0.0, 0.0),
//                     child: Text(
//                       valueOrDefault<String>(
//                         DateFormat('d/M/y')
//                             .add_jm()
//                             .format(cashBookRecord.transactionTime!),
//                         '0',
//                       ),
//                       style: FlutterFlowTheme.of(context).bodyMedium.override(
//                             fontFamily: 'Poppins',
//                             color: FlutterFlowTheme.of(context).primaryText,
//                           ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsetsDirectional.fromSTEB(
//                         0.0, 0.0, 10.0, 10.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.max,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsetsDirectional.fromSTEB(
//                               0.0, 10.0, 0.0, 0.0),
//                           child: Text(
//                             'Balance: ${valueOrDefault<String>(
//                               cashBookRecord.runningBalance.toString(),
//                               '0',
//                             )}',
//                             style: FlutterFlowTheme.of(context)
//                                 .labelSmall
//                                 .override(
//                                   fontFamily: 'Poppins',
//                                   fontSize: 14.0,
//                                   color: Colors.black,
//                                 ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsetsDirectional.fromSTEB(
//                               0.0, 10.0, 0.0, 0.0),
//                           child: Text(
//                             formatNumber(
//                               cashBookRecord.amount,
//                               formatType: FormatType.decimal,
//                               decimalType: DecimalType.automatic,
//                               currency: '₹ ',
//                             ),
//                             style: FlutterFlowTheme.of(context)
//                                 .bodyMedium
//                                 .override(
//                                   fontFamily: 'Poppins',
//                                   fontSize: 16.0,
//                                 ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
