import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gorouter_nested/screens/details_screen.dart';
import 'package:gorouter_nested/screens/root_screen_a.dart';
import 'package:gorouter_nested/screens/tab_screen.dart';
import 'package:gorouter_nested/screens/tabbed_root_screen.dart';
import 'package:gorouter_nested/widgets/scaffold_with_nav_bar.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _tabANavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'tabANav',
);
final GlobalKey<NavigatorState> _tabBNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'tabBNav',
);
final GlobalKey<NavigatorState> _tabB1NavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'tabB1Nav',
);
final GlobalKey<NavigatorState> _tabB2NavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'tabB2Nav',
);

final GoRouter appRouter = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/a',
    routes: <RouteBase>[
      StatefulShellRoute(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) {
          // This nested StatefulShellRoute demonstrates the use of a
          // custom container for the branch Navigators. In this implementation,
          // no customization is done in the builder function (navigationShell
          // itself is simply used as the Widget for the route). Instead, the
          // navigatorContainerBuilder function below is provided to
          // customize the container for the branch Navigators.
          return navigationShell;
        },
        navigatorContainerBuilder: (
          BuildContext context,
          StatefulNavigationShell navigationShell,
          List<Widget> children,
        ) {
          // Returning a customized container for the branch
          // Navigators (i.e. the `List<Widget> children` argument).
          //
          // See ScaffoldWithNavBar for more details on how the children
          // are managed (using AnimatedBranchContainer).
          return ScaffoldWithNavBar(
            navigationShell: navigationShell,
            children: children,
          );
          // NOTE: To use a Cupertino version of ScaffoldWithNavBar, replace
          // ScaffoldWithNavBar above with CupertinoScaffoldWithNavBar.
        },
        branches: <StatefulShellBranch>[
          // The route branch for the first tab of the bottom navigation bar.
          StatefulShellBranch(
            navigatorKey: _tabANavigatorKey,
            routes: <RouteBase>[
              GoRoute(
                // The screen to display as the root in the first tab of the
                // bottom navigation bar.
                path: '/a',
                builder:
                    (BuildContext context, GoRouterState state) =>
                        const RootScreenA(),
                routes: <RouteBase>[
                  // The details screen to display stacked on navigator of the
                  // first tab. This will cover screen A but not the application
                  // shell (bottom navigation bar).
                  GoRoute(
                    path: 'details',
                    builder:
                        (BuildContext context, GoRouterState state) =>
                            const DetailsScreen(label: 'A'),
                  ),
                ],
              ),
            ],
          ),

          // The route branch for the second tab of the bottom navigation bar.
          StatefulShellBranch(
            navigatorKey: _tabBNavigatorKey,
            // To enable preloading of the initial locations of branches, pass
            // `true` for the parameter `preload` (`false` is default).
            preload: true,
            // StatefulShellBranch will automatically use the first descendant
            // GoRoute as the initial location of the branch. If another route
            // is desired, specify the location of it using the defaultLocation
            // parameter.
            // defaultLocation: '/b1',
            routes: <RouteBase>[
              StatefulShellRoute(
                builder: (
                  BuildContext context,
                  GoRouterState state,
                  StatefulNavigationShell navigationShell,
                ) {
                  // Just like with the top level StatefulShellRoute, no
                  // customization is done in the builder function.
                  return navigationShell;
                },
                navigatorContainerBuilder: (
                  BuildContext context,
                  StatefulNavigationShell navigationShell,
                  List<Widget> children,
                ) {
                  // Returning a customized container for the branch
                  // Navigators (i.e. the `List<Widget> children` argument).
                  //
                  // See TabbedRootScreen for more details on how the children
                  // are managed (in a TabBarView).
                  return TabbedRootScreen(
                    navigationShell: navigationShell,
                    key: tabbedRootScreenKey,
                    children: children,
                  );
                  // NOTE: To use a PageView version of TabbedRootScreen,
                  // replace TabbedRootScreen above with PagedRootScreen.
                },
                // This bottom tab uses a nested shell, wrapping sub routes in a
                // top TabBar.
                branches: <StatefulShellBranch>[
                  StatefulShellBranch(
                    navigatorKey: _tabB1NavigatorKey,
                    routes: <GoRoute>[
                      GoRoute(
                        path: '/b1',
                        builder:
                            (BuildContext context, GoRouterState state) =>
                                const TabScreen(
                                  label: 'B1',
                                  detailsPath: '/b1/details',
                                ),
                        routes: <RouteBase>[
                          GoRoute(
                            path: 'details',
                            builder:
                                (BuildContext context, GoRouterState state) =>
                                    const DetailsScreen(
                                      label: 'B1',
                                      withScaffold: false,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  StatefulShellBranch(
                    navigatorKey: _tabB2NavigatorKey,
                    // To enable preloading for all nested branches, set
                    // `preload` to `true` (`false` is default).
                    preload: true,
                    routes: <GoRoute>[
                      GoRoute(
                        path: '/b2',
                        builder:
                            (BuildContext context, GoRouterState state) =>
                                const TabScreen(
                                  label: 'B2',
                                  detailsPath: '/b2/details',
                                ),
                        routes: <RouteBase>[
                          GoRoute(
                            path: 'details',
                            builder:
                                (BuildContext context, GoRouterState state) =>
                                    const DetailsScreen(
                                      label: 'B2',
                                      withScaffold: false,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
