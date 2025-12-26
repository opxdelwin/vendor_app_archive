// import 'package:mysanji_vendor_app/cash_book/cashbook_view_tile.dart';
// import 'package:mysanji_shared/auth/api_auth/index.dart';
// import '/flutter_flow/flutter_flow_icon_button.dart';
// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import 'cash_book_model.dart';
// export 'cash_book_model.dart';

// class CashBookWidget extends StatefulWidget {
//   const CashBookWidget({super.key});

//   @override
//   State<CashBookWidget> createState() => _CashBookWidgetState();
// }

// class _CashBookWidgetState extends State<CashBookWidget> {
//   late CashBookModel _model;

//   final scaffoldKey = GlobalKey<ScaffoldState>();

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => CashBookModel());
//   }

//   @override
//   void dispose() {
//     _model.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isiOS) {
//       SystemChrome.setSystemUIOverlayStyle(
//         SystemUiOverlayStyle(
//           statusBarBrightness: Theme.of(context).brightness,
//           systemStatusBarContrastEnforced: true,
//         ),
//       );
//     }

//     context.watch<FFAppState>();

//     return GestureDetector(
//       onTap: () => _model.unfocusNode.canRequestFocus
//           ? FocusScope.of(context).requestFocus(_model.unfocusNode)
//           : FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         key: scaffoldKey,
//         backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
//         appBar: AppBar(
//           backgroundColor: FlutterFlowTheme.of(context).primary,
//           automaticallyImplyLeading: false,
//           leading: FlutterFlowIconButton(
//             borderColor: Colors.transparent,
//             borderRadius: 30.0,
//             borderWidth: 1.0,
//             buttonSize: 60.0,
//             icon: const Icon(
//               Icons.arrow_back_rounded,
//               color: Colors.white,
//               size: 30.0,
//             ),
//             onPressed: () async {
//               context.pop();
//             },
//           ),
//           title: Text(
//             'Cash Book',
//             style: FlutterFlowTheme.of(context).headlineMedium.override(
//                   fontFamily: 'Poppins',
//                   color: Colors.white,
//                   fontSize: 22.0,
//                 ),
//           ),
//           actions: const [],
//           centerTitle: true,
//           elevation: 2.0,
//         ),
//         body: SafeArea(
//           top: true,
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                 child: ListTile(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   tileColor: FlutterFlowTheme.of(context).secondary,
//                   title: Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Flexible(
//                         child: Text(
//                           'Running Balance (Receivable):',
//                           style: TextStyle(
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       FutureBuilder(
//                         future: queryCashBookRecordOnce(
//                           parent: FFAppState().branchId,
//                           queryBuilder: (q) => q
//                               .where(
//                                 'vendor_id',
//                                 isEqualTo: currentUser.uid,
//                               )
//                               .orderBy('transaction_time', descending: true)
//                               .limit(1),
//                         ),
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState !=
//                               ConnectionState.done) {
//                             return const Text('...');
//                           }

//                           if (snapshot.data == null || snapshot.data!.isEmpty) {
//                             return const Flexible(
//                               child: Text(
//                                 'No Data Available',
//                                 textAlign: TextAlign.right,
//                               ),
//                             );
//                           }

//                           return Text(
//                             formatNumber(
//                               snapshot.data!.first.runningBalance,
//                               formatType: FormatType.decimal,
//                               decimalType: DecimalType.automatic,
//                               currency: '₹ ',
//                             ),
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                               color: Colors.black,
//                             ),
//                           );
//                         },
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: FirestorePagination(
//                   query: CashBookRecord.collection(FFAppState().branchRef)
//                       .where('vendor_id', isEqualTo: currentUserUid)
//                       .orderBy(
//                         'transaction_time',
//                         descending: true,
//                       ),
//                   isLive: true,
//                   padding: EdgeInsets.zero,
//                   shrinkWrap: true,
//                   reverse: false,
//                   scrollDirection: Axis.vertical,
//                   onEmpty: const Center(
//                     child: Text("No Items Found"),
//                   ),
//                   initialLoader: Center(
//                     child: SizedBox(
//                       width: 50.0,
//                       height: 50.0,
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           FlutterFlowTheme.of(context).primary,
//                         ),
//                       ),
//                     ),
//                   ),
//                   bottomLoader: Center(
//                     child: SizedBox(
//                       width: 50.0,
//                       height: 50.0,
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           FlutterFlowTheme.of(context).primary,
//                         ),
//                       ),
//                     ),
//                   ),
//                   itemBuilder: (context, snapshot, index) {
//                     final record = CashBookRecord.fromSnapshot(
//                       snapshot[index],
//                     );
//                     return CashbookViewTile(
//                       cashBookRecord: record,
//                       isCheckout: record.transactionType == 'vendor-checkout',
//                       isReversal: record.transactionType == 'vendor-reversal',
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
