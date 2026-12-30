import 'package:flutter/material.dart';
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

    final quickInfoCards = [
      _buildInfoCard(
        isDark: isDark,
        icon: Icons.school_rounded,
        color: AppColors.primary,
        title: isArabic ? "التعليم" : "Education",
        value: isArabic
            ? "بكالوريوس علوم الحاسب"
            : "B.S. Computer Science",
        subtitle: isArabic
            ? "جامعة المنصورة (2018 - 2022)"
            : "Mansoura University (2018 - 2022)",
      ),
      _buildInfoCard(
        isDark: isDark,
        icon: Icons.location_on_rounded,
        color: AppColors.secondary,
        title: isArabic ? "الموقع والعمل" : "Location & Work Mode",
        value: isArabic ? "المنصورة، مصر" : "Mansoura, Egypt",
        subtitle: isArabic
            ? "متاح للعمل عن بُعد محلياً وعالمياً"
            : "Open to Remote Globally",
      ),
      _buildInfoCard(
        isDark: isDark,
        icon: Icons.translate_rounded,
        color: AppColors.accent,
        title: isArabic ? "اللغات" : "Languages",
        value: isArabic ? "العربية (اللغة الأم)" : "Arabic (Native)",
        subtitle: isArabic
            ? "الإنجليزية (متقدم تقنياً)"
            : "English (Technical & Written)",
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 20 : 40),
      child: Column(
        children: [
          SectionTitle(
            tag: isArabic ? "من أنا" : "About Me",
            title: isArabic
                ? "شغف بهندسة التطبيقات المتقدمة"
                : "Passionate Mobile Engineer",
            subtitle: isArabic
                ? "خلفية أكاديمية قوية وخبرة عملية في تحويل الأفكار لتطبيقات مستقرة على المتاجر."
                : "Strong CS background and hands-on experience turning ideas into reliable store-ready apps.",
            icon: Icons.person_pin_rounded,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Unique Quick Info Cards (Education, Location, Languages) — no duplicate stats or bio
          if (isMobile)
            Column(
              children: quickInfoCards
                  .map((card) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: card,
                      ))
                  .toList(),
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < quickInfoCards.length; i++) ...[
                  Expanded(child: quickInfoCards[i]),
                  if (i < quickInfoCards.length - 1) const SizedBox(width: 16),
                ],
              ],
            ),

          SizedBox(height: isMobile ? 20 : 28),

          // Core Focus Chips
          _buildFocusChips(isDark, isMobile),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required bool isDark,
    required IconData icon,
    required Color color,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgDarkSecondary : AppColors.bgLightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.textDarkMuted
                        : AppColors.textLightMuted,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: isDark
                        ? AppColors.textDarkPrimary
                        : AppColors.textLightPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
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

  Widget _buildFocusChips(bool isDark, bool isMobile) {
    final highlights = [
      {
        "icon": Icons.architecture_rounded,
        "titleEn": "Clean Architecture",
        "titleAr": "Clean Architecture",
        "color": AppColors.primary,
      },
      {
        "icon": Icons.speed_rounded,
        "titleEn": "Real-Time Apps",
        "titleAr": "تطبيقات Real-Time",
        "color": AppColors.secondary,
      },
      {
        "icon": Icons.layers_rounded,
        "titleEn": "BLoC & Cubit",
        "titleAr": "BLoC & Cubit",
        "color": AppColors.primaryDark,
      },
      {
        "icon": Icons.verified_user_rounded,
        "titleEn": "CI/CD & Stores",
        "titleAr": "نشر ومتاجر",
        "color": AppColors.secondary,
      },
      {
        "icon": Icons.offline_bolt_rounded,
        "titleEn": "Offline-First",
        "titleAr": "Offline-First",
        "color": AppColors.accent,
      },
      {
        "icon": Icons.map_rounded,
        "titleEn": "Maps & GPS",
        "titleAr": "خرائط و GPS",
        "color": AppColors.primary,
      },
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
                isArabic
                    ? item["titleAr"] as String
                    : item["titleEn"] as String,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 13,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textDarkSecondary
                      : AppColors.textLightSecondary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
