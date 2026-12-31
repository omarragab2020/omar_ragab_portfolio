import 'package:flutter/material.dart';

import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import 'animated_counter.dart';
import 'glass_container.dart';

class StatsSection extends StatefulWidget {
  final bool isArabic;

  const StatsSection({super.key, required this.isArabic});

  @override
  State<StatsSection> createState() => _StatsSectionState();
}

class _StatsSectionState extends State<StatsSection>
    with WidgetsBindingObserver {
  ScrollPosition? _scrollPosition;
  bool _hasEnteredViewport = false;
  static const double _visibilityThreshold = 0.3;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkVisibility();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollPosition?.removeListener(_checkVisibility);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _attachScrollListener();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkVisibility();
    });
  }

  @override
  void didUpdateWidget(covariant StatsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    _attachScrollListener();
  }

  void _attachScrollListener() {
    final newPosition = Scrollable.maybeOf(context)?.position;
    if (newPosition == _scrollPosition) return;
    _scrollPosition?.removeListener(_checkVisibility);
    _scrollPosition = newPosition;
    if (_scrollPosition != null) {
      _scrollPosition!.addListener(_checkVisibility);
    }
  }

  void _checkVisibility() {
    if (!mounted || _hasEnteredViewport) return;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final height = renderObject.size.height;
    if (height <= 0) return;

    final top = renderObject.localToGlobal(Offset.zero).dy;
    final bottom = top + height;
    final screenHeight = MediaQuery.of(context).size.height;

    final visibleTop = top.clamp(0.0, screenHeight);
    final visibleBottom = bottom.clamp(0.0, screenHeight);
    final visibleFraction = (visibleBottom - visibleTop) / height;

    if (visibleFraction >= _visibilityThreshold) {
      setState(() => _hasEnteredViewport = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        "targetValue": PortfolioData.yearsOfExperience,
        "suffix": "+",
        "labelEn": "Years of Experience",
        "labelAr": "سنوات من الخبرة العملية",
        "icon": Icons.work_history_rounded,
        "color": AppColors.primary,
      },
      {
        "targetValue": PortfolioData.totalProjects,
        "suffix": "",
        "labelEn": "Completed Projects",
        "labelAr": "مشاريع وتطبيقات منجزة",
        "icon": Icons.phone_android_rounded,
        "color": AppColors.secondary,
      },
      {
        "targetValue": 50,
        "suffix": "K+",
        "labelEn": "Active App Users",
        "labelAr": "مستخدمين نشطين للتطبيقات",
        "icon": Icons.group_rounded,
        "color": AppColors.accent,
      },
      {
        "targetValue": PortfolioData.storeProjectsCount,
        "suffix": "",
        "labelEn": "Store-Published Apps",
        "labelAr": "تطبيقات منشورة بالمتاجر",
        "icon": Icons.storefront_rounded,
        "color": AppColors.primaryDark,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 650;
        final isTablet =
            constraints.maxWidth >= 650 && constraints.maxWidth < 1000;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isMobile ? 2 : (isTablet ? 2 : 4),
            crossAxisSpacing: isMobile ? 8 : 16,
            mainAxisSpacing: isMobile ? 8 : 16,
            childAspectRatio: isMobile ? 1.75 : 1.35,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];
            final targetValue = item["targetValue"] as int;
            final suffix = item["suffix"] as String;
            final color = item["color"] as Color;

            return GlassContainer(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 10 : 16,
                vertical: isMobile ? 10 : 18,
              ),
              borderRadius: isMobile ? 16 : 20,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(isMobile ? 5 : 8),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item["icon"] as IconData,
                          color: color,
                          size: isMobile ? 14 : 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedCounter(
                        targetValue: targetValue,
                        suffix: suffix,
                        play: _hasEnteredViewport,
                        duration: const Duration(milliseconds: 1800),
                        style: TextStyle(
                          fontSize: isMobile ? 20 : 26,
                          fontWeight: FontWeight.w900,
                          color: color,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 4 : 8),
                  Text(
                    widget.isArabic
                        ? item["labelAr"] as String
                        : item["labelEn"] as String,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 13,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.textDarkSecondary
                          : AppColors.textLightSecondary,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
