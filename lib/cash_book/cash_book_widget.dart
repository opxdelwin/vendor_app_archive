import 'package:mysanji_shared/app_state.dart';
import 'package:mysanji_vendor_app/cash_book/cashbook_view_tile.dart';
import 'package:mysanji_shared/api_list_widgets.dart';
import 'package:mysanji_shared/repositories/journal_entry/class.dart';
import 'package:mysanji_shared/repositories/journal_entry/repo.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'cash_book_model.dart';
export 'cash_book_model.dart';

class CashBookWidget extends StatefulWidget {
  const CashBookWidget({super.key});

  @override
  State<CashBookWidget> createState() => _CashBookWidgetState();
}

class _CashBookWidgetState extends State<CashBookWidget> {
  late CashBookModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CashBookModel());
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
          'Cash Book',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Poppins',
                color: Colors.white,
                fontSize: 22.0,
              ),
        ),
        actions: const [],
        centerTitle: true,
        elevation: 2.0,
      ),
      body: SafeArea(
        top: true,
        child: ApiListView<JournalEntry>(
          repository: JournalEntryRepository(),
          padding: EdgeInsets.zero,
          itemsPerPage: 20,
          enablePullToRefresh: true,
          loadingWidget: Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
          ),
          emptyWidget: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No journal entries found'),
              ],
            ),
          ),
          errorBuilder: (error) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: $error'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // This will trigger a rebuild and reload
                    setState(() {});
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          itemBuilder: (context, journalEntry, index) {
            return CashbookViewTile(
              journalEntry: journalEntry,
            );
          },
        ),
      ),
    );
  }
}
