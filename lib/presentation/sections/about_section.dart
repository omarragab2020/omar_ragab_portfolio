import 'package:flutter/material.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  final bool isArabic;

  const AboutSection({super.key, required this.isArabic});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 24 : 48),
      child: Column(
        children: [
          SectionTitle(
            tag: isArabic ? "من أنا" : "About Me",
            title: isArabic
                ? "شغف بهندسة التطبيقات المتقدمة"
                : "Passionate Mobile Engineer",
            subtitle: isArabic
                ? "أبني تطبيقات محمولة عالية الأداء، موثوقة، وقابلة للتوسع باستخدام أحدث معايير هندسة البرمجيات."
                : "Building high-performance, reliable, and scalable mobile apps using modern software engineering standards.",
            icon: Icons.person_pin_rounded,
          ),
          SizedBox(height: isMobile ? 24 : 40),

          // Fact Grid - Professional credibility metrics
          if (!isMobile) _buildFactGrid(context, isDark),
          if (!isMobile) const SizedBox(height: 40),

          // Bio text with two columns on desktop
          if (isMobile) _buildMobileBio(context, isDark),
          if (!isMobile) _buildDesktopBio(context, isDark),

          const SizedBox(height: 32),

          // Skills chips grid (compact horizontal)
          _buildSkillsChips(context, isDark, isMobile),
        ],
      ),
    );
  }

  Widget _buildFactGrid(BuildContext context, bool isDark) {
    final facts = [
      {
        "labelEn": "Years Experience",
        "labelAr": "سنوات خبرة",
        "value": "${PortfolioData.yearsOfExperience}+",
        "icon": Icons.timeline_rounded,
        "color": AppColors.primary,
      },
      {
        "labelEn": "Production Apps",
        "labelAr": "تطبيقات إنتاجية",
        "value": "${PortfolioData.totalProjects}",
        "icon": Icons.mobile_friendly_rounded,
        "color": AppColors.secondary,
      },
      {
        "labelEn": "Users Served",
        "labelAr": "مستخدمين",
        "value": "50K+",
        "icon": Icons.people_rounded,
        "color": AppColors.accent,
      },
      {
        "labelEn": "Store Apps",
        "labelAr": "تطبيقات على المتاجر",
        "value": "${PortfolioData.storeProjectsCount}",
        "icon": Icons.store_rounded,
        "color": AppColors.primaryDark,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: facts.length,
      itemBuilder: (context, index) {
        final f = facts[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDarkSecondary : AppColors.bgLightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                blurRadius: 10,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: (f["color"] as Color).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  f["icon"] as IconData,
                  color: f["color"] as Color,
                  size: 24,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                f["value"] as String,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: isDark
                      ? AppColors.textDarkPrimary
                      : AppColors.textLightPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                isArabic ? f["labelAr"] as String : f["labelEn"] as String,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textDarkSecondary
                      : AppColors.textLightSecondary,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileBio(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          isArabic ? PortfolioData.bioAr : PortfolioData.bioEn,
          style: TextStyle(
            fontSize: 15,
            height: 1.7,
            color: isDark
                ? AppColors.textDarkSecondary
                : AppColors.textLightSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        _buildEducationRow(context, isDark),
      ],
    );
  }

  Widget _buildDesktopBio(BuildContext context, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? PortfolioData.bioAr : PortfolioData.bioEn,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.8,
                  color: isDark
                      ? AppColors.textDarkSecondary
                      : AppColors.textLightSecondary,
                ),
              ),
              const SizedBox(height: 24),
              _buildEducationRow(context, isDark),
            ],
          ),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 4,
          child: _buildAboutStats(context, isDark),
        ),
      ],
    );
  }

  Widget _buildEducationRow(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDarkSecondary : AppColors.bgLightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.school_rounded,
            color: AppColors.primary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? "بكالوريوس علوم الحاسب" : "B.S. Computer Science",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.textDarkPrimary
                        : AppColors.textLightPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isArabic ? "جامعة المنصورة (2018 - 2022)" : "Mansoura University (2018 - 2022)",
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark
                        ? AppColors.textDarkSecondary
                        : AppColors.textLightSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutStats(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isArabic ? "الأرقام تتحدث" : "By the Numbers",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: isDark
                ? AppColors.textDarkPrimary
                : AppColors.textLightPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ...[
          {
            "labelEn": "Production Apps",
            "labelAr": "تطبيقات إنتاجية",
            "value": "${PortfolioData.totalProjects}",
          },
          {
            "labelEn": "Store Deployments",
            "labelAr": "نشر على المتاجر",
            "value": "${PortfolioData.storeProjectsCount}",
          },
          {
            "labelEn": "Years Experience",
            "labelAr": "سنوات خبرة",
            "value": "${PortfolioData.yearsOfExperience}+",
          },
        ].map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      item["value"] as String,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    isArabic ? item["labelAr"] as String : item["labelEn"] as String,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.textDarkSecondary
                          : AppColors.textLightSecondary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSkillsChips(BuildContext context, bool isDark, bool isMobile) {
    final highlights = [
      {"icon": Icons.architecture_rounded, "titleEn": "Clean Architecture", "titleAr": "Clean Architecture", "color": AppColors.primary},
      {"icon": Icons.speed_rounded, "titleEn": "Real-Time Apps", "titleAr": "تطبيقات Real-Time", "color": AppColors.secondary},
      {"icon": Icons.layers_rounded, "titleEn": "BLoC & Cubit", "titleAr": "BLoC & Cubit", "color": AppColors.primaryDark},
      {"icon": Icons.verified_user_rounded, "titleEn": "CI/CD & Stores", "titleAr": "نشر ومتاجر", "color": AppColors.secondary},
      {"icon": Icons.offline_bolt_rounded, "titleEn": "Offline-First", "titleAr": "Offline-First", "color": AppColors.accent},
      {"icon": Icons.map_rounded, "titleEn": "Maps & GPS", "titleAr": "خرائط و GPS", "color": AppColors.primary},
    ];

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: isMobile ? 8 : 10,
      runSpacing: isMobile ? 8 : 10,
      children: highlights.map((item) {
        final color = item["color"] as Color;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 14,
            vertical: isMobile ? 7 : 8,
          ),
          decoration: BoxDecoration(
            color: isDark ? AppColors.bgDarkSecondary : AppColors.bgLightCard,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                item["icon"] as IconData,
                size: isMobile ? 13 : 15,
                color: color,
              ),
              const SizedBox(width: 6),
              Text(
                isArabic ? item["titleAr"] as String : item["titleEn"] as String,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 13,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.textDarkSecondary : AppColors.textLightSecondary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
