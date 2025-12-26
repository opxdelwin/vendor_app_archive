import 'package:mysanji_shared/app_state.dart';
import 'package:mysanji_vendor_app/orders_page/tabs/packed_orders_tab.dart';
import 'package:mysanji_vendor_app/orders_page/tabs/pending_order_tab.dart';
import 'package:mysanji_vendor_app/orders_page/tabs/queued_orders_tab.dart';
import 'package:mysanji_vendor_app/orders_page/tabs/status_tab.dart';
import '/components/run_report_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'orders_page_model.dart';
export 'orders_page_model.dart';

class OrdersPageWidget extends StatefulWidget {
  const OrdersPageWidget({super.key});

  @override
  State<OrdersPageWidget> createState() => _OrdersPageWidgetState();
}

class _OrdersPageWidgetState extends State<OrdersPageWidget>
    with TickerProviderStateMixin {
  late OrdersPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrdersPageModel());

    _model.tabBarController = TabController(
      vsync: this,
      length: 4,
      initialIndex: 1,
    )..addListener(() => setState(() {}));

    _model.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isiOS) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarBrightness: Theme.of(context).brightness,
          systemStatusBarContrastEnforced: true,
        ),
      );
    }

    context.watch<FFAppState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primary,
        automaticallyImplyLeading: false,
        leading: FlutterFlowIconButton(
          borderColor: Colors.transparent,
          borderRadius: 30.0,
          borderWidth: 1.0,
          buttonSize: 60.0,
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: Colors.white,
            size: 30.0,
          ),
          onPressed: () async {
            context.pop();
          },
        ),
        title: Text(
          'Orders',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Poppins',
                color: Colors.white,
                fontSize: 22.0,
              ),
        ),
        actions: [
          FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.content_paste_rounded,
              color: FlutterFlowTheme.of(context).white,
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
                    padding: MediaQuery.viewInsetsOf(context),
                    child: RunReportWidget(
                      ordersPageModel: _model,
                    ),
                  );
                },
              ).then((value) => safeSetState(() {}));
            },
          ),
        ],
        centerTitle: true,
        elevation: 2.0,
      ),
      body: SafeArea(
        top: true,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Column(
                children: [
                  Align(
                    alignment: const Alignment(0.0, 0),
                    child: TabBar(
                      labelColor: FlutterFlowTheme.of(context).primary,
                      labelStyle: FlutterFlowTheme.of(context).bodyMedium,
                      unselectedLabelStyle: const TextStyle(),
                      indicatorColor: FlutterFlowTheme.of(context).secondary,
                      tabs: const [
                        Tab(
                          text: 'Queued',
                          icon: FaIcon(
                            FontAwesomeIcons.bagShopping,
                          ),
                        ),
                        Tab(
                          text: 'Pending',
                          icon: FaIcon(
                            FontAwesomeIcons.userClock,
                          ),
                        ),
                        Tab(
                          text: 'Packed',
                          icon: FaIcon(
                            Icons.all_inbox_sharp,
                          ),
                        ),
                        Tab(
                          text: 'Status',
                          icon: FaIcon(
                            FontAwesomeIcons.solidThumbsUp,
                          ),
                        ),
                      ],
                      controller: _model.tabBarController,
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _model.tabBarController,
                      children: [
                        const QueuedOrderTab(),
                        const PendingOrderTab(),
                        const PackedOrdersTab(),
                        StatusTab(
                          key: ValueKey(
                            'StatusTab'
                            '-${_model.lower.millisecondsSinceEpoch}'
                            ':${_model.upper.millisecondsSinceEpoch}',
                          ),
                          ordersPageModel: _model,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
