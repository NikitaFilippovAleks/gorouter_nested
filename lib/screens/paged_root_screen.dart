import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Alternative implementation of TabbedRootScreen, demonstrating the use of
/// a [PageView].
// ignore: unreachable_from_main
class PagedRootScreen extends StatefulWidget {
  /// Constructs a PagedRootScreen
  // ignore: unreachable_from_main
  const PagedRootScreen({
    required this.navigationShell,
    required this.children,
    super.key,
  });

  /// The current state of the parent StatefulShellRoute.
  // ignore: unreachable_from_main
  final StatefulNavigationShell navigationShell;

  /// The children (branch Navigators) to display in the [TabBarView].
  // ignore: unreachable_from_main
  final List<Widget> children;

  @override
  State<StatefulWidget> createState() => _PagedRootScreenState();
}

/// Alternative implementation _TabbedRootScreenState, demonstrating the use of
/// a PageView.
class _PagedRootScreenState extends State<PagedRootScreen> {
  late final PageController _pageController = PageController(
    initialPage: widget.navigationShell.currentIndex,
  );

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Section B root (tab ${widget.navigationShell.currentIndex + 1})',
        ),
      ),
      body: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              ElevatedButton(
                onPressed: () => _animateToPage(0),
                child: const Text('Tab 1'),
              ),
              ElevatedButton(
                onPressed: () => _animateToPage(1),
                child: const Text('Tab 2'),
              ),
            ],
          ),
          Expanded(
            child: PageView(
              onPageChanged: (int i) => widget.navigationShell.goBranch(i),
              controller: _pageController,
              children: widget.children,
            ),
          ),
        ],
      ),
    );
  }

  void _animateToPage(int index) {
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 500),
        curve: Curves.bounceOut,
      );
    }
  }
}
