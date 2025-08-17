import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:collection/collection.dart';

@visibleForTesting
// ignore: public_member_api_docs
final GlobalKey<TabbedRootScreenState> tabbedRootScreenKey =
    GlobalKey<TabbedRootScreenState>(debugLabel: 'TabbedRootScreen');

/// Builds a nested shell using a [TabBar] and [TabBarView].
class TabbedRootScreen extends StatefulWidget {
  /// Constructs a TabbedRootScreen
  const TabbedRootScreen({
    required this.navigationShell,
    required this.children,
    super.key,
  });

  /// The current state of the parent StatefulShellRoute.
  final StatefulNavigationShell navigationShell;

  /// The children (branch Navigators) to display in the [TabBarView].
  final List<Widget> children;

  @override
  State<StatefulWidget> createState() => TabbedRootScreenState();
}

@visibleForTesting
// ignore: public_member_api_docs
class TabbedRootScreenState extends State<TabbedRootScreen>
    with SingleTickerProviderStateMixin {
  @visibleForTesting
  // ignore: public_member_api_docs
  late final TabController tabController = TabController(
    length: widget.children.length,
    vsync: this,
    initialIndex: widget.navigationShell.currentIndex,
  );

  void _switchedTab() {
    if (tabController.index != widget.navigationShell.currentIndex) {
      widget.navigationShell.goBranch(tabController.index);
    }
  }

  @override
  void initState() {
    super.initState();
    tabController.addListener(_switchedTab);
  }

  @override
  void dispose() {
    tabController.removeListener(_switchedTab);
    tabController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant TabbedRootScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    tabController.index = widget.navigationShell.currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    final List<Tab> tabs =
        widget.children
            .mapIndexed((int i, _) => Tab(text: 'Tab ${i + 1}'))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Section B root (tab: ${widget.navigationShell.currentIndex + 1})',
        ),
        bottom: TabBar(
          controller: tabController,
          tabs: tabs,
          onTap: (int tappedIndex) => _onTabTap(context, tappedIndex),
        ),
      ),
      body: TabBarView(controller: tabController, children: widget.children),
    );
  }

  void _onTabTap(BuildContext context, int index) {
    widget.navigationShell.goBranch(index);
  }
}
