import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mysanji_vendor_app/auth/firebase_auth/auth_util.dart';
import 'package:mysanji_vendor_app/backend/api_requests/api_calls.dart';
import 'package:mysanji_vendor_app/backend/backend.dart';
import 'package:mysanji_vendor_app/components/empty_widget.dart';
import 'package:mysanji_vendor_app/components/update_quantity_widget.dart';
import 'package:mysanji_vendor_app/components/url_launcher.dart';
import 'package:mysanji_vendor_app/flutter_flow/custom_functions.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_icon_button.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_theme.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_widgets.dart';
import 'package:mysanji_vendor_app/orders_page/orders_page_model.dart';
import 'package:mysanji_vendor_app/orders_page/widgets/icon_text_info_widget.dart';

class PendingOrderTab extends StatelessWidget {
  const PendingOrderTab({super.key});

  Future<void> reportPackage({
    required PackagesRecord package,
    required BuildContext context,
  }) async {
    if (FFAppState().branchRef == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Error With AppState. Logout and restart the app.',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          duration: const Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
      return;
    }

    final message = '*----- Report Package -----*\n'
        'packageID : ${package.packageId}\n'
        'orderID   : ${package.orderId}\n'
        'status    : ${package.status}\n'
        'customer  : ${package.customerName}\n'
        'Phone Num : ${package.phoneNumber}\n\n'
        'message   : ';

    final apiResponse = await CustomerCareNumber.call(
      branchCode: FFAppState().branchRef!.id,
    );
    final number = Map.from(apiResponse.jsonBody)['customer_care_number'];

    await UrlLauncher.launchWhatsapp(phone: number, message: message);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<PackagesRecord>>(
      stream: queryPackagesRecord(
        parent: FFAppState().branchRef,
        queryBuilder: (packagesRecord) => packagesRecord
            .where(
          'vendor_id',
          isEqualTo: currentUserUid,
        )
            .whereIn(
          'status',
          ['pending', 'processing'],
        ).orderBy('ordered_time', descending: true),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
          );
        }
        List<PackagesRecord> listViewPackagesRecordList = snapshot.data!;
        if (listViewPackagesRecordList.isEmpty) {
          return const Center(
            child: EmptyWidget(),
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondary,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Builder(
                      builder: (context) {
                        final orderByItem = newCustomFunction2(
                          listViewPackagesRecordList.toList(),
                        ).toList();

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          children: List.generate(orderByItem.length,
                              (orderByItemIndex) {
                            final orderByItemItem =
                                orderByItem[orderByItemIndex];
                            return Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 5.0, 0.0, 5.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    orderByItemItem.productName,
                                    style:
                                        FlutterFlowTheme.of(context).bodyMedium,
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        orderByItemItem.quantity.toString(),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium,
                                      ),
                                      Text(
                                        orderByItemItem.unit,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ),
                ),
              ),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemCount: listViewPackagesRecordList.length,
                itemBuilder: (context, listViewIndex) {
                  final listViewPackagesRecord =
                      listViewPackagesRecordList[listViewIndex];

                  return Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        16.0, 16.0, 16.0, 0.0),
                    child: Container(
                      width: 100.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 10.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        listViewPackagesRecord.productName,
                                        maxLines: 2,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Poppins',
                                              fontSize: 16.0,
                                            ),
                                      ),
                                      if (listViewPackagesRecord
                                          .hasCutType()) ...[
                                        const SizedBox(height: 8),
                                        Text(
                                          listViewPackagesRecord.cutType ??
                                              "No Cut Type",
                                          maxLines: 2,
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily: 'Poppins',
                                                fontSize: 16.0,
                                              ),
                                        ),
                                      ]
                                    ],
                                  ),
                                  FlutterFlowIconButton(
                                    borderColor: Colors.transparent,
                                    borderRadius: 30.0,
                                    borderWidth: 1.0,
                                    buttonSize: 60.0,
                                    icon: FaIcon(
                                      FontAwesomeIcons.balanceScale,
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      size: 30.0,
                                    ),
                                    onPressed: () async {
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        enableDrag: false,
                                        context: context,
                                        builder: (context) {
                                          return Padding(
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: UpdateQuantityWidget(
                                              quantity: listViewPackagesRecord
                                                  .quantity,
                                              productRef:
                                                  listViewPackagesRecord,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 5.0, 0.0),
                                  child: Text(
                                    listViewPackagesRecord.quantity.toString(),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          fontSize: 18.0,
                                        ),
                                  ),
                                ),
                                Text(
                                  listViewPackagesRecord.unit,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Poppins',
                                        fontSize: 16.0,
                                      ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 8.0, 0.0, 15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: IconTextInfoWidget(
                                      iconData: Icons.shopping_bag,
                                      text: listViewPackagesRecord.packageId
                                          .maybeHandleOverflow(
                                        maxChars: 12,
                                        fromEnd: true,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: IconTextInfoWidget(
                                        text: listViewPackagesRecord.productId
                                            .maybeHandleOverflow(maxChars: 6),
                                        iconData: Icons.event_note_sharp),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: IconTextInfoWidget(
                                      iconData: Icons.access_time_outlined,
                                      text: valueOrDefault<String>(
                                        dateTimeFormat('d MMM, y  h:mm a',
                                            listViewPackagesRecord.orderedTime),
                                        '0',
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: IconTextInfoWidget(
                                      iconData: Icons.delivery_dining,
                                      text: listViewPackagesRecord.vendorId
                                          .maybeHandleOverflow(maxChars: 6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FFButtonWidget(
                                  onPressed: () => reportPackage(
                                    context: context,
                                    package: listViewPackagesRecord,
                                  ),
                                  text: 'Report Issue',
                                  options: FFButtonOptions(
                                    width: 130.0,
                                    height: 40.0,
                                    padding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                    iconPadding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBtnText,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily: 'Poppins',
                                          color: const Color(0xFFFF0000),
                                          fontSize: 14.0,
                                        ),
                                    elevation: 0.0,
                                    borderSide: const BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                ),
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      await OrdersPageModel.markPackageAsPacked(
                                        record: listViewPackagesRecord,
                                        context: context,
                                      );
                                    },
                                    text: 'Packed',
                                    icon: const Icon(
                                      Icons.thumb_up,
                                      size: 15.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: 130.0,
                                      height: 50.0,
                                      padding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          const EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'Poppins',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontSize: 14.0,
                                          ),
                                      elevation: 2.0,
                                      borderSide: const BorderSide(
                                        color: Colors.transparent,
                                        width: 0.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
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
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
