import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconly/iconly.dart';

import '../../../app/utils/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
final int currentIndex;
final Function(int) onTap;
final bool showBottomNav;

const CustomBottomNavBar({
super.key,
required this.currentIndex,
required this.onTap,
this.showBottomNav = true,
});

@override
Widget build(BuildContext context) {
return Padding(
padding: EdgeInsets.only(
bottom: MediaQuery.of(context).padding.bottom + 16.h,
left: 32.w,
right: 32.w,
),
child: SizedBox(
height: 70.h,

        child: ClipRRect(
          borderRadius: BorderRadius.circular(100.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 8, // ⬅️ Controls blur strength
              sigmaY: 8,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.light.withOpacity(0.5),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3), // soft border
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(100.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.15),
                    offset: Offset(0, 6.h),
                    blurRadius: 16.r,
                    spreadRadius: 2.r,
                  ),
                  BoxShadow(
                    color: AppColors.main.withOpacity(0.1),
                    offset: Offset(0, 3.h),
                    blurRadius: 8.r,
                    spreadRadius: 0,
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(
                    index: 0,
                    icon: IconlyLight.home,
                    selectedIcon: IconlyBold.home,
                    isSelected: currentIndex == 0,
                    onTap: () => onTap(0),
                  ),
                  _buildMiddleTab(
                    isSelected: currentIndex == 1,
                    onTap: () => onTap(1),
                  ),
                  _buildNavItem(
                    index: 2,
                    icon: IconlyLight.setting,
                    selectedIcon: IconlyBold.setting,
                    isSelected: currentIndex == 2,
                    onTap: () => onTap(2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

}

Widget \_buildNavItem({
required int index,
required IconData icon,
required IconData selectedIcon,
required bool isSelected,
required VoidCallback onTap,
}) {
return Expanded(
child: GestureDetector(
onTap: onTap,
behavior: HitTestBehavior.opaque,
child: Container(
color: Colors.transparent,
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
AnimatedContainer(
duration: const Duration(milliseconds: 300),
curve: Curves.easeInOut,
padding: EdgeInsets.all(8.w),
child: Icon(
isSelected ? selectedIcon : icon,
size: 26.sp,
color: isSelected
? AppColors.primary
: AppColors.textSecondary,
),
),
SizedBox(height: 2.h),
// ✅ Show bottom indicator only for first (0) and last (2)
if (index == 0 || index == 2)
AnimatedContainer(
duration: const Duration(milliseconds: 300),
width: isSelected ? 20.w : 0,
height: 2.h,
decoration: BoxDecoration(
color: AppColors.primary,
borderRadius: BorderRadius.circular(2.r),
),
),
],
),
),
),
);
}

Widget \_buildMiddleTab({
required bool isSelected,
required VoidCallback onTap,
}) {
return Expanded(
child: GestureDetector(
onTap: onTap,
behavior: HitTestBehavior.opaque,
child: Container(
color: Colors.transparent,
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
AnimatedContainer(
duration: const Duration(milliseconds: 300),
curve: Curves.easeInOut,
width: isSelected ? 52.w : 50.w,
height: isSelected ? 52.h : 50.h,
decoration: BoxDecoration(
gradient: LinearGradient(
colors: isSelected
? [AppColors.primary, AppColors.main]
: [
AppColors.primary.withOpacity(0.4),
AppColors.main.withOpacity(0.4),
],
),
borderRadius: BorderRadius.circular(100.r),
boxShadow: [
BoxShadow(
color: AppColors.primary.withOpacity(0.7),
offset: Offset(0, 4.h),
blurRadius: 24.r,
spreadRadius: 1.r,
),
],
),
child: Icon(
Icons.add_rounded,
size: isSelected ? 38.sp : 36.sp,
color: AppColors.light,
),
),
],
),
),
),
);
}
}

// lib/features/home/screens/home_tab_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';

import '../../../app/localization/app_localizations.dart';
import '../../../app/network/token_storage.dart';
import '../../../app/utils/app_colors.dart';
import '../../../shared/helpers/notification_service.dart';
import '../../chat/providers/conversations_provider.dart';
import '../../donor/providers/donor_provider.dart';
import '../../notifications/providers/notification_provider.dart';
import '../../profile/providers/user_provider.dart';
import '../../request/screens/request_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../../user/screens/user_screen.dart';
import '../widgets/custom_bottom_navbar.dart';

class HomeTabScreen extends StatefulWidget {
const HomeTabScreen({super.key});

@override
State<HomeTabScreen> createState() => HomeTabScreenState();
}

class HomeTabScreenState extends State<HomeTabScreen>
with WidgetsBindingObserver {
int \_currentIndex = 0;
final GlobalKey<RequestScreenState> \_requestScreenKey =
GlobalKey<RequestScreenState>();

final GlobalKey<UserScreenState> \_userScreenKey =
GlobalKey<UserScreenState>();

late final List<Widget> \_screens;

bool \_requestScreenInitialized = false;
bool \_showBottomNav = false;

final ScrollController \_userScreenScrollController = ScrollController();
final ScrollController \_requestScreenScrollController = ScrollController();
final ScrollController \_settingsScreenScrollController = ScrollController();

bool \_initializedAfterToken = false;

@override
void initState() {
super.initState();
WidgetsBinding.instance.addObserver(this);

    _screens = [
      UserScreen(
        key: _userScreenKey,
        scrollController: _userScreenScrollController,
      ),
      RequestScreen(
        key: _requestScreenKey,
        scrollController: _requestScreenScrollController,
        onRequestSuccess: () {
          setState(() {
            _currentIndex = 0;
          });

          WidgetsBinding.instance.addPostFrameCallback((_) {
            _userScreenKey.currentState?.refreshBloodRequests();
          });
        },
      ),
      SettingsScreen(scrollController: _settingsScreenScrollController),
    ];

    TokenStorage.tokenNotifier.addListener(_onTokenChanged);

    // Run token-independent initialization
    WidgetsBinding.instance.addPostFrameCallback((_) async {
       final token = await TokenStorage.getToken();
       if (token != null && token.isNotEmpty) {
           if (mounted) {
              context.read<NotificationProvider>().fetchUnreadCount();
           }
       }

      // Try to fetch conversations immediately if user is available
      _tryFetchConversations();

      // Also listen for user changes (will be called when user loads)
      final userProvider = context.read<UserProvider>();
      userProvider.addListener(_onUserChanged);
    });

}

void \_onUserChanged() {
// When user becomes available, fetch conversations
\_tryFetchConversations();
}

void \_tryFetchConversations() {
final token = TokenStorage.tokenNotifier.value;
if (token != null && token.isNotEmpty) {
final userProvider = context.read<UserProvider>();
final userId = userProvider.user?.id;

      // Fix: Check for pending donor approval (persistent fallback)
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted) {
          await NotificationService.checkPendingDonorApproval(context);
        }
      });

      if (userId != null) {
        final conversationsProvider = context.read<ConversationsProvider>();
        // Only fetch if not already loaded
        if (conversationsProvider.conversations.isEmpty &&
            !conversationsProvider.isLoading) {
          debugPrint('🏠 HomeTab: Fetching conversations for user $userId');
          conversationsProvider.fetchConversations(userId);
        }
      }
    }

}

@override
void dispose() {
\_userScreenScrollController.dispose();
\_requestScreenScrollController.dispose();
\_settingsScreenScrollController.dispose();
WidgetsBinding.instance.removeObserver(this);
TokenStorage.tokenNotifier.removeListener(\_onTokenChanged);

    // Remove user listener
    try {
      context.read<UserProvider>().removeListener(_onUserChanged);
    } catch (_) {}

    super.dispose();

}

void \_onTokenChanged() {
final token = TokenStorage.tokenNotifier.value;
if (token != null && token.isNotEmpty && !\_initializedAfterToken) {
\_initializedAfterToken = true;

      // Run token-dependent initialization
      context.read<NotificationProvider>().fetchUnreadCount();

      // Fetch conversations for unread count
      _tryFetchConversations();

      // Any other APIs that require token can go here
    }

}

void goToRequestScreen() {
setState(() {
\_currentIndex = 1;
});

    if (!_requestScreenInitialized) {
      _requestScreenKey.currentState?.initializeForm();
      _requestScreenInitialized = true;
    }

}

@override
void didChangeAppLifecycleState(AppLifecycleState state) {
if (state == AppLifecycleState.resumed) {
final token = TokenStorage.tokenNotifier.value;
if (token != null && token.isNotEmpty) {
context.read<NotificationProvider>().fetchUnreadCount();

        // Refresh conversations for unread count
        final userProvider = context.read<UserProvider>();
        final userId = userProvider.user?.id;
        if (userId != null) {
          context.read<ConversationsProvider>().fetchConversations(userId);
        }
      }
    }

}

void \_handleIndexChanged(int index) {
if (index == 1) {
final userProvider = context.read<UserProvider>();

      final roles = userProvider.userRoles ?? [];

      final isDonor = roles.contains('donor');

      if (isDonor) {
        _navigateToRequestScreen();
      } else {
        _showRequestOptionsBottomSheet(context);
      }
    } else {
      setState(() {
        _currentIndex = index;
      });
      if (index == 1 && !_requestScreenInitialized) {
        _requestScreenKey.currentState?.initializeForm();
        _requestScreenInitialized = true;
      }
    }

}

void \_navigateToRequestScreen() {
setState(() {
\_currentIndex = 1;
});
if (!\_requestScreenInitialized) {
\_requestScreenKey.currentState?.initializeForm();
\_requestScreenInitialized = true;
}
}

void showBottomNav() {
if (mounted) {
setState(() => \_showBottomNav = true);
}
}

void \_showRequestOptionsBottomSheet(BuildContext context) {
final t = AppLocalizations.of(context);
final userProvider = context.read<UserProvider>();
final donorProvider = context.read<DonorProvider>();

    final donorStatus =
        donorProvider.donorStatus ?? userProvider.user?.donor?.status;

    final isPending = (donorStatus?.toLowerCase() == 'pending');

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 16.h,
          bottom: MediaQuery.of(context).padding.bottom + 16.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              t.requestOptions,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 20.h),

            // Option 1: Create Blood Request (always enabled)
            _buildBottomSheetOption(
              context: context,
              icon: Icons.bloodtype_outlined,
              title: t.createBloodRequest,
              subtitle: t.createBloodRequestSubtitle,
              onTap: () {
                Navigator.pop(context);
                _navigateToRequestScreen();
              },
            ),
            SizedBox(height: 12.h),

            // Option 2: Become a Donor (conditional)
            if (isPending)
              _buildPendingDonorTile(
                context: context,
                title: t.becomeDonorPending,
                subtitle: t.becomeDonorPendingSubtitle,
              )
            else
              _buildBottomSheetOption(
                context: context,
                icon: IconlyLight.heart,
                title: t.becomeDonor,
                subtitle: t.becomeDonorSubtitle,
                onTap: () {
                  Navigator.pop(context);
                  context.push('/become-donor');
                },
              ),
          ],
        ),
      ),
    );

}

@override
Widget build(BuildContext context) {
final double statusBarHeight = MediaQuery.of(context).padding.top;
final t = AppLocalizations.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBody: true,
        body: Column(
          children: [
            _HomeAppBar(
              statusBarHeight: statusBarHeight,
              currentIndex: _currentIndex,
              t: t,
            ),
            Expanded(
              child: IndexedStack(index: _currentIndex, children: _screens),
            ),
          ],
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: _handleIndexChanged,
          showBottomNav: _showBottomNav,
        ),
      ),
    );

}

Widget \_buildBottomSheetOption({
required BuildContext context,
required IconData icon,
required String title,
required String subtitle,
required VoidCallback onTap,
}) {
return InkWell(
borderRadius: BorderRadius.circular(12.r),
onTap: onTap,
child: Container(
padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
decoration: BoxDecoration(
color: AppColors.light,
borderRadius: BorderRadius.circular(12.r),
border: Border.all(color: AppColors.tint.withOpacity(0.3), width: 1),
),
child: Row(
children: [
Container(
width: 44.w,
height: 44.w,
decoration: BoxDecoration(
color: AppColors.tint,
borderRadius: BorderRadius.circular(10.r),
),
child: Icon(icon, size: 22.sp, color: AppColors.primary),
),
SizedBox(width: 14.w),
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: TextStyle(
fontSize: 15.sp,
fontWeight: FontWeight.w600,
color: AppColors.textPrimary,
),
),
SizedBox(height: 2.h),
Text(
subtitle,
style: TextStyle(
fontSize: 12.sp,
color: AppColors.textSecondary,
),
),
],
),
],
),
),
);
}

Widget \_buildPendingDonorTile({
required BuildContext context,
required String title,
required String subtitle,
}) {
final t = AppLocalizations.of(context);

    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(t.becomeDonorPendingMessage)));
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColors.light.withOpacity(0.6),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.tint.withOpacity(0.3), width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                color: AppColors.tint.withOpacity(0.5),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                IconlyLight.heart,
                size: 22.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(width: 14.w),

            // 👇 Expanded to make text responsive
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

}
}

class \_HomeAppBar extends StatelessWidget {
const \_HomeAppBar({
required this.statusBarHeight,
required this.currentIndex,
required this.t,
});

final double statusBarHeight;
final int currentIndex;
final AppLocalizations t;

@override
Widget build(BuildContext context) {
return AnimatedContainer(
duration: const Duration(milliseconds: 250),
curve: Curves.easeOut,
height: 60.h + statusBarHeight,
width: double.infinity,
child: Container(
padding: EdgeInsets.only(top: statusBarHeight, left: 16.w, right: 16.w),
decoration: BoxDecoration(
gradient: LinearGradient(
colors: [
AppColors.primary,
AppColors.main,
AppColors.main.withOpacity(0.85),
],
begin: Alignment.topLeft,
end: Alignment.bottomRight,
),
boxShadow: [
BoxShadow(
color: AppColors.primary.withOpacity(0.2),
offset: Offset(0, 2.h),
blurRadius: 20.r,
spreadRadius: 4.r,
),
BoxShadow(
color: AppColors.main.withOpacity(0.1),
offset: Offset(0, 1.h),
blurRadius: 12.r,
spreadRadius: 2.r,
),
],
),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
// Left Section: Either Logo (for Home) or Title (for others)
currentIndex == 0
? Row(
children: [
ClipOval(
child: Image.asset(
'assets/icons/app_logo.png',
width: 30.w,
height: 30.w,
fit: BoxFit.contain,
),
),
SizedBox(width: 10.w),
Text(
t.appTitle,
style: TextStyle(
fontSize: 20.sp,
fontWeight: FontWeight.bold,
color: AppColors.light,
),
),
],
)
: Text(
currentIndex == 1 ? t.bloodRequests : t.settings,
style: TextStyle(
fontSize: 20.sp,
fontWeight: FontWeight.bold,
color: AppColors.light,
),
),

            currentIndex == 0
                ? Row(
                    children: [
                      // 💬 CHAT ICON WITH BADGE
                      Consumer<ConversationsProvider>(
                        builder: (context, conversationsProvider, child) {
                          final totalUnread = conversationsProvider
                              .conversations
                              .fold<int>(
                                0,
                                (sum, conv) => sum + conv.unreadCount,
                              );

                          return InkWell(
                            borderRadius: BorderRadius.circular(20.r),
                            onTap: () {
                              context.push('/conversations').then((_) {
                                // Refresh conversations when returning
                                final userProvider = context
                                    .read<UserProvider>();
                                final userId = userProvider.user?.id;
                                if (userId != null) {
                                  conversationsProvider.fetchConversations(
                                    userId,
                                  );
                                }
                              });
                            },
                            child: Container(
                              width: 36.w,
                              height: 36.w,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 8.r,
                                    offset: Offset(0, 3.h),
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Center(
                                    child: Icon(
                                      Icons.chat_bubble_outline_rounded,
                                      size: 20.sp,
                                      color: Colors.white,
                                    ),
                                  ),

                                  // 🔴 Unread badge (matching notification badge)
                                  if (totalUnread > 0)
                                    Positioned(
                                      right: -6.w,
                                      top: -6.h,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: totalUnread > 99
                                              ? 4.w
                                              : 5.w,
                                          vertical: totalUnread > 99
                                              ? 2.h
                                              : 3.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.danger,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.light,
                                            width: 1.2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.danger
                                                  .withOpacity(0.4),
                                              blurRadius: 4.r,
                                              offset: Offset(0, 2.h),
                                            ),
                                          ],
                                        ),
                                        child: Text(
                                          totalUnread > 99
                                              ? '99+'
                                              : '$totalUnread',
                                          style: TextStyle(
                                            color: AppColors.light,
                                            fontSize: totalUnread > 99
                                                ? 8.sp
                                                : 9.sp,
                                            fontWeight: FontWeight.bold,
                                            height: 1.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(width: 24.w),

                      // 🔔 NOTIFICATION ICON (MATCHED EXACTLY TO CHAT ICON)
                      Consumer<NotificationProvider>(
                        builder: (context, provider, child) {
                          return InkWell(
                            borderRadius: BorderRadius.circular(20.r),
                            onTap: () {
                              context.push('/notifications').then((_) {
                                provider.fetchUnreadCount();
                              });
                            },
                            child: Container(
                              width: 36.w,
                              height: 36.w,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 8.r,
                                    offset: Offset(0, 3.h),
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Center(
                                    child: Icon(
                                      Icons.notifications_rounded,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),

                                  // 🔴 Same badge (top-right unchanged)
                                  if (provider.unreadCount > 0)
                                    Positioned(
                                      right: -6.w,
                                      top: -6.h,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: provider.unreadCount > 99
                                              ? 4.w
                                              : 5.w,
                                          vertical: provider.unreadCount > 99
                                              ? 2.h
                                              : 3.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.danger,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.light,
                                            width: 1.2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.danger
                                                  .withOpacity(0.4),
                                              blurRadius: 4.r,
                                              offset: Offset(0, 2.h),
                                            ),
                                          ],
                                        ),
                                        child: Text(
                                          provider.unreadCount > 99
                                              ? '99+'
                                              : '${provider.unreadCount}',
                                          style: TextStyle(
                                            color: AppColors.light,
                                            fontSize: provider.unreadCount > 99
                                                ? 8.sp
                                                : 9.sp,
                                            fontWeight: FontWeight.bold,
                                            height: 1.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  )
                : SizedBox(width: 28.w),
          ],
        ),
      ),
    );

}
}
