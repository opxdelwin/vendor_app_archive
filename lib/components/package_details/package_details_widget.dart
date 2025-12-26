import 'package:mysanji_shared/app_state.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_shared/auth/firebase_auth/firebase_auth_manager.dart';
import 'package:mysanji_shared/auth/base_auth_user_provider.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package_details_model.dart';
export 'package_details_model.dart';

class PackageDetailsWidget extends StatefulWidget {
  const PackageDetailsWidget({
    super.key,
    required this.orderId,
  });

  final String orderId;

  @override
  State<PackageDetailsWidget> createState() => _PackageDetailsWidgetState();
}

class _PackageDetailsWidgetState extends State<PackageDetailsWidget> {
  late PackageDetailsModel _model;
  late TextStyle boldStyle;
  // Cache for agent fetch results to prevent multiple DB calls
  final Map<String, Future<DeliveryAgent?>> _agentCache = {};

  Future<DeliveryAgent?> agentFetchFuture(String? agentId) async {
    if (agentId == null || agentId.isEmpty) {
      return null;
    }

    // Return cached result if available
    if (_agentCache.containsKey(agentId)) {
      return _agentCache[agentId]!;
    }

    // Store and return new fetch operation
    final future = _fetchDeliveryAgent(agentId);
    _agentCache[agentId] = future;
    return future;
  }

  Future<DeliveryAgent?> _fetchDeliveryAgent(String agentId) async {
    try {
      final agent = await Repositories.deliveryAgents.getById(agentId);
      return agent;
    } catch (e) {
      Logger.e('Error fetching delivery agent: $e');
    }
    return null;
  }

  Future<List<OrderItem>> _getOrderItems() async {
    try {
      final response =
          await Repositories.orderItems.getOrderItems(widget.orderId);
      if (response.success && response.data != null) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      Logger.e('Error fetching order items: $e');
    }
    return [];
  }

  double _calculateItemTotal(OrderItem item) {
    double basePrice = item.product.pricing?.purchase ?? 0;
    double cutPrice = item.cutOption?.price ?? 0;
    return (basePrice + cutPrice) * item.quantity;
  }

  double _calculateTotalAmount(List<OrderItem> items) {
    return items
        .where((item) => item.status != OrderStatus.CANCELLED)
        .fold(0.0, (total, item) => total + _calculateItemTotal(item));
  }

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PackageDetailsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    boldStyle = FlutterFlowTheme.of(context).bodyMedium.override(
          fontFamily: 'Poppins',
          fontSize: 16.0,
        );
    context.watch<FFAppState>();

    return FutureBuilder<List<OrderItem>>(
      key: ValueKey('Details:${widget.orderId}'),
      future: _getOrderItems(),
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
        List<OrderItem> containerPackagesRecordList = snapshot.data!
            .where((e) => e.vendorId == currentUser?.uid)
            .toList();
        return Material(
          color: Colors.transparent,
          elevation: 5.0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Container(
            width: double.infinity,
            height: 653.7,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(0.0),
                bottomRight: Radius.circular(0.0),
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            0.0, 12.0, 0.0, 0.0),
                        child: Container(
                          width: 50.0,
                          height: 4.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).lineColor,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        16.0, 16.0, 16.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order Details',
                          style: FlutterFlowTheme.of(context).headlineMedium,
                        ),
                        FlutterFlowIconButton(
                          borderColor: Colors.transparent,
                          borderRadius: 30.0,
                          borderWidth: 1.0,
                          buttonSize: 60.0,
                          icon: Icon(
                            Icons.cancel_outlined,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 30.0,
                          ),
                          onPressed: () async {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      16.0,
                      0.0,
                      16.0,
                      8.0,
                    ),
                    child: Text(
                      'Order ID: ${widget.orderId}',
                      style: FlutterFlowTheme.of(context).bodySmall,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 0.0, 0.0),
                        child: Text(
                          'Total',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 16.0,
                                  ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 16.0, 0.0),
                        child: Text(
                          formatNumber(
                            _calculateTotalAmount(containerPackagesRecordList),
                            formatType: FormatType.decimal,
                            decimalType: DecimalType.automatic,
                            currency: '₹ ',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 16.0,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 0.0, 0.0),
                        child: Text(
                          'Assigned To  ',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    fontSize: 16.0,
                                  ),
                        ),
                      ),
                      Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 16.0, 0.0),
                          child: FutureBuilder<DeliveryAgent?>(
                            key: ValueKey('Details.Agent:${widget.orderId}'),
                            future: agentFetchFuture(
                              containerPackagesRecordList.first.deliveryAgentId,
                            ),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState !=
                                  ConnectionState.done) {
                                return Text(
                                  'Loading',
                                  style: boldStyle,
                                );
                              }
                              if (snapshot.hasError || snapshot.data == null) {
                                return Text(
                                  'No Agent',
                                  style: boldStyle,
                                );
                              }
                              return Text(
                                snapshot.data!.name,
                                style: boldStyle,
                              );
                            },
                          )),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                        0.0, 4.0, 0.0, 0.0),
                    child: Builder(
                      builder: (context) {
                        final packagesList = containerPackagesRecordList;
                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(packagesList.length,
                                (packagesListIndex) {
                              final packagesListItem =
                                  packagesList[packagesListIndex];
                              return Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    16.0, 12.0, 16.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      width: 2.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 12.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsetsDirectional
                                              .fromSTEB(16.0, 12.0, 16.0, 12.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  packagesListItem.product.name,
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Poppins',
                                                        fontSize: 16.0,
                                                      ),
                                                ),
                                              ),
                                              Text(
                                                '${packagesListItem.quantity.toString()} ${packagesListItem.product.unitOfMeasure}',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          fontSize: 16.0,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsetsDirectional
                                              .fromSTEB(16.0, 0.0, 16.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Text(
                                                    packagesListItem.product.id
                                                        .maybeHandleOverflow(
                                                      maxChars: 12,
                                                      fromEnd: true,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          color: const Color(
                                                              0xFF898888),
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                packagesListItem.vendorId
                                                    .maybeHandleOverflow(
                                                        maxChars: 6),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          color: const Color(
                                                              0xFF898888),
                                                          fontSize: 14.0,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsetsDirectional
                                              .fromSTEB(16.0, 8.0, 16.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Text(
                                                    packagesListItem
                                                            .cutOption?.name ??
                                                        "No Cut Type",
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsetsDirectional
                                                            .fromSTEB(10.0, 0.0,
                                                            0.0, 0.0),
                                                    child: Text(
                                                      packagesListItem
                                                                  .cutOption !=
                                                              null
                                                          ? "${packagesListItem.cutOption!.price}/kg"
                                                          : "",
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                packagesListItem.status.name
                                                    .toLowerCase(),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          color: () {
                                                            if (packagesListItem
                                                                    .status ==
                                                                OrderStatus
                                                                    .NEW) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .warning;
                                                            } else if (packagesListItem
                                                                    .status ==
                                                                OrderStatus
                                                                    .PICKED) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary;
                                                            } else if (packagesListItem
                                                                    .status ==
                                                                OrderStatus
                                                                    .DELIVERED) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary;
                                                            } else if (packagesListItem
                                                                    .status ==
                                                                OrderStatus
                                                                    .PACKED) {
                                                              return FlutterFlowTheme
                                                                      .of(context)
                                                                  .info;
                                                            } else if (packagesListItem
                                                                    .status ==
                                                                OrderStatus
                                                                    .CANCELLED) {
                                                              return const Color(
                                                                  0xFFD31C1C);
                                                            } else {
                                                              return const Color(
                                                                  0x00000000);
                                                            }
                                                          }(),
                                                          fontSize: 16.0,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsetsDirectional
                                              .fromSTEB(16.0, 0.0, 16.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                formatNumber(
                                                  _calculateItemTotal(
                                                      packagesListItem),
                                                  formatType:
                                                      FormatType.decimal,
                                                  decimalType:
                                                      DecimalType.automatic,
                                                  currency: '₹ ',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Poppins',
                                                          fontSize: 18.0,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
