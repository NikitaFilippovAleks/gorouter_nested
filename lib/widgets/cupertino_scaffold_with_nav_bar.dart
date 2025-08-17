import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Alternative version of [ScaffoldWithNavBar], using a [CupertinoTabScaffold].
// ignore: unused_element, unreachable_from_main
class CupertinoScaffoldWithNavBar extends StatefulWidget {
  /// Constructs an [ScaffoldWithNavBar].
  // ignore: unreachable_from_main
  const CupertinoScaffoldWithNavBar({
    required this.navigationShell,
    required this.children,
    Key? key,
  }) : super(key: key ?? const ValueKey<String>('ScaffoldWithNavBar'));

  /// The navigation shell and container for the branch Navigators.
  // ignore: unreachable_from_main
  final StatefulNavigationShell navigationShell;

  /// The children (branch Navigators) to display in a custom container
  /// ([AnimatedBranchContainer]).
  // ignore: unreachable_from_main
  final List<Widget> children;

  @override
  State<StatefulWidget> createState() => _CupertinoScaffoldWithNavBarState();
}

class _CupertinoScaffoldWithNavBarState
    extends State<CupertinoScaffoldWithNavBar> {
  late final CupertinoTabController tabController = CupertinoTabController(
    initialIndex: widget.navigationShell.currentIndex,
  );

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      controller: tabController,
      tabBar: CupertinoTabBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Section A'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Section B'),
        ],
        currentIndex: widget.navigationShell.currentIndex,
        onTap: (int index) => _onTap(context, index),
      ),
      // Note: It is common to use CupertinoTabView for the tabBuilder when
      // using CupertinoTabScaffold and CupertinoTabBar. This would however be
      // redundant when using StatefulShellRoute, since a separate Navigator is
      // already created for each branch, meaning we can simply use the branch
      // Navigator Widgets (i.e. widget.children) directly.
      tabBuilder: (BuildContext context, int index) => widget.children[index],
    );
  }

  void _onTap(BuildContext context, int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }
}
