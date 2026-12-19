import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/screens/about_screen.dart';
import 'package:pengingat_odalan_pura/screens/calendar_screen.dart';
import 'package:pengingat_odalan_pura/screens/pura_detail_screen.dart';
import 'package:pengingat_odalan_pura/screens/pura_form_screen.dart';
import 'package:pengingat_odalan_pura/screens/pura_list_screen.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

/// Konfigurasi navigasi utama aplikasi menggunakan go_router.
final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return _AppShellScaffold(
          location: state.uri.path,
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PuraListScreen(),
          ),
        ),
        GoRoute(
          path: '/kalender',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: CalendarScreen(),
          ),
        ),
        GoRoute(
          path: '/tentang',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: AboutScreen(),
          ),
        ),
      ],
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/pura/baru',
      builder: (context, state) => const PuraFormScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/pura/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return PuraDetailScreen(puraId: id);
      },
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/pura/:id/edit',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        return PuraFormScreen(puraId: id);
      },
    ),
  ],
);

class _AppShellScaffold extends StatelessWidget {
  final String location;
  final Widget child;

  const _AppShellScaffold({
    required this.location,
    required this.child,
  });

  int get _activeIndex {
    if (location.startsWith('/kalender')) return 1;
    if (location.startsWith('/tentang')) return 2;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          child,
          Positioned(
            left: AppSpacing.pageMargin,
            right: AppSpacing.pageMargin,
            bottom: AppSpacing.lg,
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 390),
                  child: Row(
                    children: [
                      Expanded(
                        child: _FloatingNavPill(
                          activeIndex: _activeIndex,
                          onSelect: (index) {
                            switch (index) {
                              case 0:
                                context.go('/');
                              case 1:
                                context.go('/kalender');
                              case 2:
                                context.go('/tentang');
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _AddPuraFab(
                        onPressed: () => context.push('/pura/baru'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingNavPill extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const _FloatingNavPill({
    required this.activeIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.charcoalNav,
        borderRadius: AppRadius.pill,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavItem(
              label: 'Daftar',
              icon: Icons.format_list_bulleted,
              isActive: activeIndex == 0,
              onTap: () => onSelect(0),
            ),
          ),
          Expanded(
            child: _NavItem(
              label: 'Kalender',
              icon: Icons.calendar_month,
              isActive: activeIndex == 1,
              onTap: () => onSelect(1),
            ),
          ),
          Expanded(
            child: _NavItem(
              label: 'Tentang',
              icon: Icons.info_outline,
              isActive: activeIndex == 2,
              onTap: () => onSelect(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final foregroundColor = isActive
        ? AppColors.onSurface
        : AppColors.onCharcoalNav.withValues(alpha: 0.8);

    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: Material(
        color: isActive ? AppColors.cardSurface : Colors.transparent,
        borderRadius: AppRadius.full,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.full,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: foregroundColor),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: foregroundColor,
                          fontWeight:
                              isActive ? FontWeight.w600 : FontWeight.w500,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddPuraFab extends StatelessWidget {
  final VoidCallback onPressed;

  const _AddPuraFab({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Tambah Pura',
      child: Tooltip(
        message: 'Tambah Pura',
        child: Material(
          color: AppColors.terracottaCoral,
          borderRadius: AppRadius.full,
          elevation: 4,
          shadowColor: Colors.black.withValues(alpha: 0.2),
          child: InkWell(
            onTap: onPressed,
            borderRadius: AppRadius.full,
            child: const SizedBox(
              width: 56,
              height: 56,
              child: Icon(
                Icons.add,
                color: AppColors.onPrimary,
                size: 26,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
