import 'package:easy_debounce/easy_debounce.dart';
import 'package:mysanji_vendor_app/components/popups/product_filter/product_filter_popup.dart';
import 'package:mysanji_vendor_app/product_page/product_item_tile.dart';
import '/backend/backend.dart';
import '/components/empty_widget.dart';
import '/components/product_status_update_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'product_page_model.dart';
export 'product_page_model.dart';

class ProductPageWidget extends StatefulWidget {
  const ProductPageWidget({super.key});

  @override
  State<ProductPageWidget> createState() => _ProductPageWidgetState();
}

class _ProductPageWidgetState extends State<ProductPageWidget> {
  late ProductPageModel _model;
  late bool selectAllValue;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductPageModel());
    _model.searchKeyController ??= TextEditingController();
    _model.searchKeyFocusNode ??= FocusNode();

    _model.addListener(() => safeSetState(() {}));

    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
    selectAllValue = false;
  }

  @override
  void dispose() {
    _model.dispose();
    selectAllValue = false;
    super.dispose();
  }

  void checkboxOnChanged(bool? value, int index) {
    if (value == null) {
      return;
    }

    if (value) {
      _model.selectedIndex.add(index);
      _model.notifyListeners();
    } else {
      _model.selectedIndex.remove(index);
      _model.notifyListeners();
    }
  }

  Future<void> fabOnPressedUpdate() async {
    final newVisibility = await showModalBottomSheet(
      isScrollControlled: true,
      enableDrag: false,
      context: context,
      builder: (context) {
        return Padding(
          padding: MediaQuery.viewInsetsOf(context),
          child: const ProductStatusUpdateWidget(
            returnValue: true,
          ),
        );
      },
    );

    if (newVisibility == null) return;

    final docs = _model.snapshot;

    for (var index in _model.selectedIndex) {
      await docs[index].reference.update(
            createProductsRecordData(showIf: newVisibility as bool),
          );
    }

    _model.isSelectionVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    final searchbarDecoration = InputDecoration(
      hintText: 'Search by Product Name',
      hintStyle: FlutterFlowTheme.of(context).bodySmall.override(
            fontFamily: 'Poppins',
            color: FlutterFlowTheme.of(context).primaryText,
          ),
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
      contentPadding: const EdgeInsetsDirectional.fromSTEB(18.0, 0.0, 0.0, 0.0),
    );

    if (isiOS) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarBrightness: Theme.of(context).brightness,
          systemStatusBarContrastEnforced: true,
        ),
      );
    }

    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () => _model.unfocusNode.canRequestFocus
          ? FocusScope.of(context).requestFocus(_model.unfocusNode)
          : FocusScope.of(context).unfocus(),
      child: Scaffold(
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
              if (_model.isSelectionVisible) {
                _model.isSelectionVisible = false;
                return;
              }
              context.pop();
            },
          ),
          title: Text(
            'Products',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Poppins',
                  color: Colors.white,
                  fontSize: 22.0,
                ),
          ),
          centerTitle: true,
          elevation: 2.0,
          actions: [
            IconButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => ProductFilterPopup(model: _model),
                );
              },
              icon: const Icon(
                Icons.filter_list_alt,
                color: Colors.white,
              ),
            )
          ],
        ),
        floatingActionButton: _model.isSelectionVisible
            ? FloatingActionButton.extended(
                onPressed: fabOnPressedUpdate,
                backgroundColor: FlutterFlowTheme.of(context).warning,
                elevation: 8.0,
                icon: const Icon(
                  Icons.edit_note_sharp,
                  color: Colors.black,
                  size: 24.0,
                ),
                label: const Text('Change Status'),
              )
            : null,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  height: 75.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondary,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 60.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 2.0,
                          color: Color(0x33000000),
                          offset: Offset(0.0, 2.0),
                        )
                      ],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: 60.0,
                            child: TextFormField(
                              controller: _model.searchKeyController,
                              focusNode: _model.searchKeyFocusNode,
                              onChanged: (_) => EasyDebounce.debounce(
                                '_model.searchKeyController',
                                const Duration(milliseconds: 2000),
                                () => setState(() {
                                  _model.updateQuery();
                                }),
                              ),
                              obscureText: false,
                              decoration: searchbarDecoration,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                  ),
                            ),
                          ),
                        ),
                        _model.searchKeyController.text == ''
                            ? Container()
                            : IconButton.filledTonal(
                                visualDensity: VisualDensity.compact,
                                style: ButtonStyle(
                                  backgroundColor: MaterialStatePropertyAll(
                                    Colors.grey.shade300,
                                  ),
                                ),
                                onPressed: () => setState(() {
                                  _model.searchKeyController.text = '';
                                  _model.updateQuery();
                                  _model.searchKeyFocusNode?.unfocus();
                                }),
                                icon: const Icon(Icons.clear),
                              ),
                        FlutterFlowIconButton(
                          borderColor: Colors.transparent,
                          borderRadius: 30.0,
                          borderWidth: 1.0,
                          buttonSize: 60.0,
                          icon: Icon(
                            Icons.search,
                            color: FlutterFlowTheme.of(context).secondary,
                            size: 30.0,
                          ),
                          onPressed: () {
                            setState(() {
                              _model.updateQuery();
                              _model.searchKeyFocusNode?.unfocus();
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_model.isSelectionVisible)
                Row(
                  children: [
                    Checkbox(
                      value: selectAllValue,
                      onChanged: (value) {
                        if (value != null && value) {
                          _model.selectedIndex = List.generate(
                            _model.snapshot.length,
                            (index) => index,
                          );
                          setState(() {
                            selectAllValue = true;
                          });
                        } else {
                          _model.selectedIndex = [];
                          setState(() {
                            selectAllValue = false;
                          });
                        }
                      },
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Select All",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              Expanded(
                child: StreamBuilder<List<ProductsRecord>>(
                  stream: _model.productsQuery,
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
                    List<ProductsRecord> listViewProductsRecordList =
                        snapshot.data!;
                    _model.snapshot = listViewProductsRecordList;
                    if (listViewProductsRecordList.isEmpty) {
                      return const Center(
                        child: EmptyWidget(),
                      );
                    }
                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: listViewProductsRecordList.length,
                      itemBuilder: (context, listViewIndex) {
                        final listViewProductsRecord =
                            listViewProductsRecordList[listViewIndex];

                        final child = GestureDetector(
                          onLongPress: () => _model.isSelectionVisible = true,
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                10.0, 12.0, 10.0, 0.0),
                            child: ProductItemTile(
                              record: listViewProductsRecord,
                              showUpdateStatus: !_model.isSelectionVisible,
                              key: Key(
                                'Keyu7v_${listViewIndex}_of_${listViewProductsRecordList.length}',
                              ),
                            ),
                          ),
                        );
                        return _model.isSelectionVisible
                            ? Row(
                                children: [
                                  Checkbox(
                                    value: _model.selectedIndex
                                        .contains(listViewIndex),
                                    onChanged: (value) => checkboxOnChanged(
                                      value,
                                      listViewIndex,
                                    ),
                                  ),
                                  Expanded(child: child)
                                ],
                              )
                            : child;
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
