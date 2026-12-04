import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:temgic_pos/app/di/di.dart';
import 'package:temgic_pos/app/router/settings/settings_navigation.dart';
import 'package:temgic_pos/app/router/settings/settings_shell_page.dart';
import 'package:temgic_pos/app/router/shell_page.dart';
import 'package:temgic_pos/features/auth/presentation/pages/login_page.dart';
import 'package:temgic_pos/features/auth/presentation/pages/registration_page.dart';
import 'package:temgic_pos/features/cash_register/presentation/pages/active_shift_page.dart';
import 'package:temgic_pos/features/cash_register/presentation/pages/cash_page.dart';
import 'package:temgic_pos/features/sales/presentation/pages/sales_page.dart';
import 'package:temgic_pos/features/tables/presentation/pages/tables_page.dart';
import 'package:temgic_pos/shared/models/sale_entry_data.dart';

/// Main application router.
///
/// `/login` lives outside the shell. The main sections live inside a
/// [StatefulShellRoute.indexedStack] so the [ShellPage] keeps a fixed AppBar
/// while preserving each branch state.
final GoRouter appRouter = GoRouter(
  observers: [TalkerRouteObserver(appLogger)],
  initialLocation: '/login',
  routes: [
    GoRoute(name: LoginPage.routeName, path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(name: RegistrationPage.routeName, path: '/register', builder: (context, state) => const RegistrationPage()),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => ShellPage(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(name: TablesPage.routeName, path: '/tables', builder: (context, state) => const TablesPage()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: SalesPage.routeName,
              path: '/sales',
              builder: (context, state) {
                final extra = state.extra;
                return SalesPage(entry: extra is SaleEntryData ? extra : null);
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: CashRegisterPage.routeName,
              path: '/cash_register',
              builder: (context, state) => const CashRegisterPage(),
              routes: [
                GoRoute(
                  name: ActiveShiftPage.routeName,
                  path: 'active',
                  builder: (context, state) =>
                      ActiveShiftPage(baseAmount: state.extra is num ? state.extra! as num : null),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(path: '/settings', redirect: (context, state) => settingsEntryDestination.path),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => SettingsShellPage(navigationShell: navigationShell),
      branches: buildSettingsShellBranches(),
    ),
  ],
);
