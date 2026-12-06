import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/routes.dart';
import '../../core/services/analytics_service.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/utils/confirm_exit_app_on_back.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/color_theme_provider.dart';
import 'home_save_fab.dart';

/// Scroll-content bottom inset for the fixed bottom tab bar.
///
/// When the bar is hidden, clearance collapses so content can use the space.
class FloatingNavScope extends InheritedWidget {
  const FloatingNavScope({
    super.key,
    required this.visible,
    required this.bottomClearance,
    required super.child,
  });

  final bool visible;
  final double bottomClearance;

  static FloatingNavScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<FloatingNavScope>();
  }

  /// Bottom padding for tab scroll bodies. Falls back when outside the shell.
  static double clearanceOf(
    BuildContext context, {
    double whenMissing = 100,
    double fabExtra = 0,
  }) {
    final scope = maybeOf(context);
    if (scope == null) return whenMissing.h + fabExtra;
    return scope.bottomClearance + fabExtra;
  }

  @override
  bool updateShouldNotify(FloatingNavScope oldWidget) {
    return visible != oldWidget.visible ||
        bottomClearance != oldWidget.bottomClearance;
  }
}

/// Shell scaffold with fixed bottom tab bar + scroll-aware hide/show.
///
/// Nav is overlaid in a [Stack] (not Scaffold.bottomNavigationBar) so hiding
/// it does not keep reserved bottom inset height.
class ScaffoldWithBottomNav extends ConsumerStatefulWidget {
  final Widget child;
  const ScaffoldWithBottomNav({super.key, required this.child});

  /// Tab bar content height excluding system safe-area inset
  /// (must match [_FloatingBottomNav] row height).
  static const double floatingBarHeight = 56;

  /// Gap between bar top and Save FAB / content.
  static const double floatingBarContentGap = 8;

  /// Extra bottom scroll room so short lists can still scroll freely enough
  /// to dismiss the bar. Covers the bar's collapsed height delta plus a
  /// generous allowance, so hide/show stays stable even on tight layouts.
  static double get scrollExtra =>
      (floatingBarHeight + floatingBarContentGap + 120).h;

  static const hideDuration = Duration(milliseconds: 260);
  static const hideCurve = Curves.easeOutCubic;

  @override
  ConsumerState<ScaffoldWithBottomNav> createState() =>
      _ScaffoldWithBottomNavState();
}

class _ScaffoldWithBottomNavState extends ConsumerState<ScaffoldWithBottomNav> {
  bool _navVisible = true;
  double _lastPixels = 0;
  double _scrollAcc = 0;

  static const _scrollThreshold = 10.0;

  /// Routes that own the bottom tab bar. Anything else under the shell hides it.
  static bool isPrimaryTabLocation(String location) {
    return location == AppRoutes.home ||
        location == AppRoutes.history ||
        location == AppRoutes.community ||
        location == AppRoutes.more;
  }

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location == AppRoutes.home) return 0;
    if (location == AppRoutes.history) return 1;
    if (location == AppRoutes.community) return 2;
    if (location == AppRoutes.more) return 3;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    const tabs = ['home', 'history', 'community', 'more'];
    AnalyticsService.instance.logScreenViewed(tabs[index], category: 'tab');
    if (!_navVisible) setState(() => _navVisible = true);
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        context.go(AppRoutes.history);
      case 2:
        context.go(AppRoutes.community);
      case 3:
        context.go(AppRoutes.more);
    }
  }

  bool _handleScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    if (notification.metrics.maxScrollExtent <= 0) return false;

    if (notification is ScrollUpdateNotification) {
      final pixels = notification.metrics.pixels;
      final delta = notification.scrollDelta ?? (pixels - _lastPixels);
      _lastPixels = pixels;

      if (pixels <= 24) {
        _scrollAcc = 0;
        if (!_navVisible) setState(() => _navVisible = true);
        return false;
      }

      // Reset accumulator when scroll direction reverses.
      if ((_scrollAcc > 0 && delta < 0) || (_scrollAcc < 0 && delta > 0)) {
        _scrollAcc = 0;
      }
      _scrollAcc += delta;

      if (_scrollAcc > _scrollThreshold && _navVisible) {
        _scrollAcc = 0;
        setState(() => _navVisible = false);
      } else if (_scrollAcc < -_scrollThreshold && !_navVisible) {
        _scrollAcc = 0;
        setState(() => _navVisible = true);
      }
    } else if (notification is ScrollEndNotification) {
      _lastPixels = notification.metrics.pixels;
      _scrollAcc = 0;
    }

    return false;
  }

  double _bottomClearance(double safeBottom) {
    if (!_navVisible) {
      // Keep a small safe gap only — do not reserve bar height while hidden.
      return safeBottom > 0 ? safeBottom : 12.h;
    }
    // Fixed bar includes safe-area padding; reserve full painted height + gap.
    return ScaffoldWithBottomNav.floatingBarHeight.h +
        safeBottom +
        ScaffoldWithBottomNav.floatingBarContentGap.h;
  }

  @override
  Widget build(BuildContext context) {
    // Tabs (incl. More) bake AppColors into TextStyles at build time and do
    // not call Theme.of, so they will not rebuild from Theme alone. Watching
    // here forces the shell + current tab to refresh as soon as theme changes
    // (e.g. while Settings is open above the shell).
    ref.watch(colorThemeProvider);
    final location = GoRouterState.of(context).matchedLocation;
    final onHome = location == AppRoutes.home;
    final showFloatingNav = isPrimaryTabLocation(location);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    // Only reserve bar clearance on primary tabs while the bar is visible.
    final clearance = showFloatingNav
        ? _bottomClearance(bottomInset)
        : (bottomInset > 0 ? bottomInset : 12.h);
    final navVisible = showFloatingNav && _navVisible;
    // Match home body + floating tab bar (emeraldDeep).
    final tabBarColor = AppColors.emeraldDeep;
    final isLight = AppColors.active.isLight;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            isLight ? Brightness.dark : Brightness.light,
        statusBarBrightness: isLight ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: tabBarColor,
        systemNavigationBarIconBrightness:
            isLight ? Brightness.dark : Brightness.light,
        systemNavigationBarDividerColor: tabBarColor,
      ),
      child: ConfirmExitAppOnBack(
        child: TweenAnimationBuilder<double>(
          duration: ScaffoldWithBottomNav.hideDuration,
          curve: ScaffoldWithBottomNav.hideCurve,
          tween: Tween<double>(end: clearance),
          builder: (context, animatedClearance, child) {
            return FloatingNavScope(
              visible: navVisible,
              bottomClearance: animatedClearance,
              child: child!,
            );
          },
          child: Scaffold(
            extendBody: true,
            backgroundColor: tabBarColor,
            floatingActionButton: onHome ? const _HomeSaveFabSlot() : null,
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            // No Scaffold.bottomNavigationBar — overlay so hide frees height.
            body: Stack(
              clipBehavior: Clip.none,
              children: [
                NotificationListener<ScrollNotification>(
                  onNotification: _handleScroll,
                  child: widget.child,
                ),
                if (showFloatingNav)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: IgnorePointer(
                      ignoring: !navVisible,
                      child: AnimatedSlide(
                        duration: ScaffoldWithBottomNav.hideDuration,
                        curve: ScaffoldWithBottomNav.hideCurve,
                        offset: navVisible ? Offset.zero : const Offset(0, 1.1),
                        child: AnimatedOpacity(
                          duration: ScaffoldWithBottomNav.hideDuration,
                          curve: ScaffoldWithBottomNav.hideCurve,
                          opacity: navVisible ? 1 : 0,
                          child: _FloatingBottomNav(
                            currentIndex: _selectedIndex(context),
                            onTap: (i) => _onTap(context, i),
                            bottomInset: bottomInset,
                          ),
                        ),
                      ),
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

/// Lifts [HomeSaveFab] above the fixed tab bar while it is visible.
class _HomeSaveFabSlot extends StatelessWidget {
  const _HomeSaveFabSlot();

  @override
  Widget build(BuildContext context) {
    final navVisible = FloatingNavScope.maybeOf(context)?.visible ?? true;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final lift = navVisible
        ? ScaffoldWithBottomNav.floatingBarHeight.h +
            safeBottom +
            ScaffoldWithBottomNav.floatingBarContentGap.h
        : 8.h;

    return AnimatedPadding(
      duration: ScaffoldWithBottomNav.hideDuration,
      curve: ScaffoldWithBottomNav.hideCurve,
      padding: EdgeInsets.only(bottom: lift),
      child: const HomeSaveFab(),
    );
  }
}

class _FloatingBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final double bottomInset;

  const _FloatingBottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.bottomInset,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = <_NavItem>[
      _NavItem.fa(
        FontAwesomeIcons.house,
        FontAwesomeIcons.solidHouse,
        l10n.navHome,
      ),
      _NavItem(
        Icons.calendar_today_outlined,
        Icons.calendar_month_rounded,
        l10n.navHistory,
      ),
      _NavItem(
        Icons.grid_view_outlined,
        Icons.grid_view_rounded,
        l10n.navCommunity,
      ),
      _NavItem(Icons.menu_rounded, Icons.menu_open_rounded, l10n.navMore),
    ];

    // Same as home / shell body background.
    final barColor = AppColors.emeraldDeep;
    final activePill = AppColors.active.isLight
        ? AppColors.iconWell
        : AppColors.goldCard;

    return Material(
      color: Colors.transparent,
      elevation: 0,
      child: Container(
        // Fixed edge-to-edge bar: no side inset, no left/right radius.
        padding: EdgeInsets.fromLTRB(4.w, 5.h, 4.w, 5.h + bottomInset),
        decoration: BoxDecoration(
          color: barColor,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF121717).withValues(alpha: 0.10),
              blurRadius: 16.r,
              offset: Offset(0, -4.h),
            ),
            BoxShadow(
              color: const Color(0xFF121717).withValues(alpha: 0.04),
              blurRadius: 4.r,
              offset: Offset(0, -1.h),
            ),
          ],
        ),
        child: SizedBox(
          height: ScaffoldWithBottomNav.floatingBarHeight.h - 10.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(items.length, (i) {
              final selected = currentIndex == i;
              return Expanded(
                child: _FloatingNavItem(
                  item: items[i],
                  selected: selected,
                  activePill: activePill,
                  onTap: () => onTap(i),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _FloatingNavItem extends StatelessWidget {
  const _FloatingNavItem({
    required this.item,
    required this.selected,
    required this.activePill,
    required this.onTap,
  });

  final _NavItem item;
  final bool selected;
  final Color activePill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor =
        selected ? AppColors.gold : AppColors.gold.withValues(alpha: 0.72);
    final iconSize = 20.r;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Bound the pill to the flex slot; keep the icon at a fixed size and
          // ellipsize the label instead of FittedBox-scaling the whole row.
          return Align(
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth,
                maxHeight: constraints.maxHeight,
              ),
              // No alignment on AnimatedContainer — that would expand the
              // pill bg to fill the flex slot instead of hugging content.
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 6.h,
                ),
                decoration: BoxDecoration(
                  color: selected ? activePill : Colors.transparent,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: iconSize,
                      height: iconSize,
                      child: Center(
                        child: item.buildIcon(
                          selected: selected,
                          color: iconColor,
                          size: iconSize,
                        ),
                      ),
                    ),
                    if (selected) ...[
                      SizedBox(width: 4.w),
                      Flexible(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          textHeightBehavior: const TextHeightBehavior(
                            applyHeightToFirstAscent: false,
                            applyHeightToLastDescent: false,
                          ),
                          style: AppTextStyles.bodySmall(context).copyWith(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gold,
                            height: 1.0,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NavItem {
  final IconData? icon;
  final IconData? activeIcon;
  final FaIconData? faIcon;
  final FaIconData? faActiveIcon;
  final String label;

  const _NavItem(this.icon, this.activeIcon, this.label)
      : faIcon = null,
        faActiveIcon = null;

  const _NavItem.fa(this.faIcon, this.faActiveIcon, this.label)
      : icon = null,
        activeIcon = null;

  Widget buildIcon({
    required bool selected,
    required Color color,
    required double size,
  }) {
    if (faIcon != null) {
      return FaIcon(
        selected ? (faActiveIcon ?? faIcon!) : faIcon!,
        color: color,
        size: size,
      );
    }
    return Icon(
      selected ? (activeIcon ?? icon!) : icon!,
      color: color,
      size: size,
    );
  }
}
