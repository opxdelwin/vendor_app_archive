// Clean replacement for FlutterFlow's messy paginated widgets
// This replaces ALL the convoluted Firebase query functions in backend.dart

import 'package:flutter/material.dart';
import 'services/api_client.dart';

class ApiListView<T> extends StatefulWidget {
  final BaseRepository<T> repository;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Map<String, String>? filters;
  final Widget? loadingWidget;
  final Widget? emptyWidget;
  final Widget Function(String error)? errorBuilder;
  final bool enablePullToRefresh;
  final EdgeInsets? padding;
  final int itemsPerPage;

  const ApiListView({
    Key? key,
    required this.repository,
    required this.itemBuilder,
    this.filters,
    this.loadingWidget,
    this.emptyWidget,
    this.errorBuilder,
    this.enablePullToRefresh = true,
    this.padding,
    this.itemsPerPage = 20,
  }) : super(key: key);

  @override
  State<ApiListView<T>> createState() => _ApiListViewState<T>();
}

class _ApiListViewState<T> extends State<ApiListView<T>> {
  final List<T> _items = [];
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasNext = true;
  String? _error;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadData();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadData() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _currentPage = 1;
    });

    try {
      final response = await widget.repository.getPaginated(
        page: 1,
        limit: widget.itemsPerPage,
        filters: widget.filters,
      );

      if (!mounted) return;

      setState(() {
        _items.clear();
        _items.addAll(response.items);
        _hasNext = response.hasNext;
        _currentPage = response.currentPage;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore || !_hasNext) return;
    print('_loadMore called');

    setState(() => _isLoadingMore = true);

    try {
      final response = await widget.repository.getPaginated(
        page: _currentPage + 1,
        limit: widget.itemsPerPage,
        filters: widget.filters,
      );

      if (!mounted) return;

      setState(() {
        _items.addAll(response.items);
        _hasNext = response.hasNext;
        _currentPage = response.currentPage;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoadingMore = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading more data: $e')),
      );
    }
  }

  Future<void> _refresh() async {
    await _loadData();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading && _items.isEmpty) {
      return widget.loadingWidget ??
          const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _items.isEmpty) {
      return widget.errorBuilder?.call(_error!) ??
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: $_error'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _loadData,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
    }

    if (_items.isEmpty) {
      return widget.emptyWidget ??
          const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No items found'),
              ],
            ),
          );
    }

    final listView = ListView.builder(
      controller: _scrollController,
      padding: widget.padding,
      itemCount: _items.length + (_hasNext ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= _items.length) {
          return Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.center,
            child: _isLoadingMore
                ? const CircularProgressIndicator()
                : const SizedBox.shrink(),
          );
        }

        return widget.itemBuilder(context, _items[index], index);
      },
    );

    if (widget.enablePullToRefresh) {
      return RefreshIndicator(
        onRefresh: _refresh,
        child: listView,
      );
    }

    return listView;
  }
}
