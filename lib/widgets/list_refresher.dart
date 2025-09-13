

import 'package:flutter/material.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class RefreshWrapper extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;

  const RefreshWrapper({
    Key? key,
    required this.child,
    required this.onRefresh,
    required this.onLoadMore,
  }) : super(key: key);

  @override
  _RefreshWrapperState createState() => _RefreshWrapperState();
}

class _RefreshWrapperState extends State<RefreshWrapper> {
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: _refreshController,
      enablePullDown: true,
      enablePullUp: true,
      onRefresh: () async {
        await widget.onRefresh();
        _refreshController.refreshCompleted(resetFooterState: true);
      },
      onLoading: () async {
        await widget.onLoadMore();
        _refreshController.loadComplete();
      },
      header: WaterDropHeader(
        complete: Container(),
      ),
      footer: ClassicFooter(
        loadingText: 'Loading...',
        noDataText: 'No more data',
        idleText: '',
        canLoadingText: 'Release to load more',
      ),
      child: widget.child,
    );
  }
}