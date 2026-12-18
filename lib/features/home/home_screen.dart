import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/common_constants.dart';
import 'package:vlts_swc/common_utils/common_functions.dart';
import 'package:vlts_swc/core/animations/hero_header_scroll_animation.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/storage/shared_prefs_service.dart';
import 'package:vlts_swc/features/home/modules/ulbWiseReport/ulb_wise_report_screen.dart';
import 'package:vlts_swc/features/home/dashboard_modules/dashboard_modules_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/employee_type_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/ulb_performance_section.dart';
import 'package:vlts_swc/features/home/dashboard_modules/vehicle_type_section.dart';
import 'package:vlts_swc/features/home/viewModels/home_view_model.dart';
import 'package:vlts_swc/models/DashboardModel.dart';
import 'package:vlts_swc/models/ProfileModel.dart';
import 'package:vlts_swc/features/home/hero_header_content.dart';
import 'package:vlts_swc/widgets/common_empty_view.dart';
import 'package:vlts_swc/widgets/common_shimmer.dart';
import 'package:vlts_swc/widgets/side_menu.dart';
import 'package:vlts_swc/widgets/common_bottom_nav_bar.dart';
import 'package:vlts_swc/extensions/Extensions.dart';

import '../compaints/view/complaints_tab.dart';
import '../profile/view/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final HomeViewModel homeViewModel = Get.put(HomeViewModel());

  // Stored preference values fetched from SharedPreferences
  bool isFirstLaunch = false;
  bool isLoggedIn = false;
  int _currentIndex = 0;
  ProfileModel? _userProfile;
  DateTime? _lastBackPressTime;
  late final ScrollController _homeScrollController;
  late final HeroHeaderScrollController _heroScrollAnimation;

  @override
  void initState() {
    super.initState();
    _homeScrollController = ScrollController();
    _heroScrollAnimation = HeroHeaderScrollController(
      scrollController: _homeScrollController,
    );
    _fetchPreferences();
    _loadUserProfile();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      homeViewModel.fetchDashboardData();
    });
  }

  @override
  void dispose() {
    _heroScrollAnimation.dispose();
    _homeScrollController.dispose();
    super.dispose();
  }

  /// Fetches preferences synchronously on screen load without await
  void _fetchPreferences() {
    isFirstLaunch = SharedPrefsService.isFirstLaunch;
    isLoggedIn = SharedPrefsService.isLoggedIn;
  }

  Future<void> _loadUserProfile() async {
    try {
      final profile = await SharedPrefsService.getProfile();
      if (mounted) {
        setState(() {
          _userProfile = profile;
        });
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
          _scaffoldKey.currentState?.closeDrawer();
          return;
        }

        if (_currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
          return;
        }

        final now = DateTime.now();
        if (_lastBackPressTime == null ||
            now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          CommonFunctions.showToast(strings.pressBackAgainToExit, isError: true,);
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
      key: _scaffoldKey,
      drawer: SideMenu(user: _userProfile),
      backgroundColor: colorScheme.surface,
      extendBody: true,
      bottomNavigationBar: CommonBottomNavBar(
        currentIndex: _currentIndex,
        onItemSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              const toolbarContentHeight = 66.0;
              final stickyToolbarHeight = MediaQuery.paddingOf(context).top + toolbarContentHeight;

              return Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Layer 1: Scroll-collapsible Hero Header at the top (type_id = 1)
                      HeroHeaderScrollAnimation(
                        controller: _heroScrollAnimation,
                        child: Obx(() {
                          DashboardModel? summarySection;
                          for (final section in homeViewModel.dashboardDataList) {
                            if (section.typeId?.toInt() == CommonConstants.dashboardSummaryTypeId) {
                              summarySection = section;
                              break;
                            }
                          }
                          return HeroHeaderContent(
                            onProfileTap: () => _scaffoldKey.currentState?.openDrawer(),
                            onNotificationTap: () =>
                                CommonFunctions.showSnackBar(
                                  context,
                                  strings.notificationsClicked,
                                ),
                            user: _userProfile,
                            userInitials: _userProfile?.name?.getInitials(),
                            summarySection: summarySection,
                          );
                        }),
                      ),

                      // Layer 2: Body card placed ON TOP of header with top curve,
                      // overlap, elevation shadow, and natural scrolling
                      Expanded(
                        child: AnimatedBuilder(
                          animation: _heroScrollAnimation,
                          child: SingleChildScrollView(
                            controller: _homeScrollController,
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            child: Container(
                              width: double.infinity,
                              constraints: BoxConstraints(
                                minHeight: constraints.maxHeight * 0.6,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surface,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(32),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.shadow.withValues(
                                      alpha: 0.12,
                                    ),
                                    blurRadius: 18,
                                    offset: const Offset(0, -6),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.fromLTRB(18, 20, 18, 96,),
                              child: _HomeBodyContent(
                                onViewAllCategories: () =>
                                    CommonFunctions.showSnackBar(context, strings.categories),
                              ),
                            ),
                          ),
                          builder: (context, scrollChild) {
                            return Padding(
                              padding: EdgeInsets.only(
                                top: _heroScrollAnimation.bodyTopInset(
                                  stickyToolbarHeight,
                                ),
                              ),
                              child: Transform.translate(
                                offset: Offset(0, -_heroScrollAnimation.overlapOffset,),
                                child: scrollChild,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  // Layer 3: Fixed Sticky Toolbar that gradually reveals its background
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: StickyHeroToolbar(
                      controller: _heroScrollAnimation,
                      backgroundColor: colorScheme.surface,
                      shadowColor: colorScheme.shadow,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: colorScheme.onSurface,
                      builder: (context, bgOpacity, fgColor) {
                        if (bgOpacity <= 0.02) {
                          return const IgnorePointer(
                            child: SizedBox(height: toolbarContentHeight),
                          );
                        }
                        return Opacity(
                          opacity: bgOpacity,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 8,
                            ),
                            child: SizedBox(
                              height: 50,
                              child: Center(
                                child: Text(
                                  strings.appTitle,
                                  style: TextStyle(
                                    color: fgColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.3,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),

          // Tab 1: Reports
          UlbWiseReportScreen(
            onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
          ),

          // Tab 2: Complaints
          ComplaintsTab(
            onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
          ),

          // Tab 3: Profile
          ProfileTab(
            user: _userProfile,
            onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
          ),
        ],
      ),
      ),
    );
  }
}

/// Categories Sheet Content with Trend Card, Header, and Category List
class _HomeBodyContent extends StatefulWidget {
  final VoidCallback onViewAllCategories;

  const _HomeBodyContent({required this.onViewAllCategories});

  @override
  State<_HomeBodyContent> createState() => _HomeBodyContentState();
}

class _HomeBodyContentState extends State<_HomeBodyContent> {
  @override
  Widget build(BuildContext context) {
    final HomeViewModel homeViewModel = Get.find<HomeViewModel>();

    return Obx(() {
      final sections = homeViewModel.dashboardDataList;

      if (homeViewModel.isLoading.value) {
          return const SizedBox(
            width: double.infinity,
            child: CommonShimmer(
              itemCount: 8,
              spacing: 14,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
            ),
          );
      }

      if (homeViewModel.isError && homeViewModel.dashboardDataList.isEmpty) {
        return const Padding(
          padding: EdgeInsets.only(top: 40),
          child: CommonEmptyView(),
        );
      }

      final bodySections = <Widget>[];
      for (final section in sections) {
        final widget = _buildSection(section);
        if (widget != null) {
          if (bodySections.isNotEmpty) {
            bodySections.add(const SizedBox(height: 20));
          }
          bodySections.add(widget);
        }
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: bodySections,
      );
    });
  }

  Widget? _buildSection(DashboardModel section) {
    final items = section.items;
    if (items == null || items.isEmpty) return null;

    switch (section.typeId?.toInt()) {
      case CommonConstants.dashboardSummaryTypeId:
        // Rendered in HeroHeaderContent above the body sheet.
        return null;
      case CommonConstants.dashboardModulesTypeId:
        return DashboardModulesSection(section: section);
      case CommonConstants.employeeTypeId:
        return EmployeeTypeSection(section: section);
      case CommonConstants.vehicleTypeId:
        return VehicleTypeSection(section: section);
      case CommonConstants.ulbPerformanceTypeId:
        return UlbPerformanceSection(section: section);
      default:
        return null;
    }
  }
}

/// Backwards-compatibility alias for MainScreen
typedef MainScreen = HomeScreen;
