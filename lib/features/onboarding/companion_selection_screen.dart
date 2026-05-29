import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';

class CompanionSelectionScreen extends StatefulWidget {
  const CompanionSelectionScreen({super.key});

  @override
  State<CompanionSelectionScreen> createState() =>
      _CompanionSelectionScreenState();
}

class _CompanionSelectionScreenState extends State<CompanionSelectionScreen> {
  int _selectedIndex = 0;

  final List<_CompanionData> _companions = [
    _CompanionData(
      name: 'Luna',
      personality: 'Tenang & Sabar',
      description:
          'Luna adalah pendamping yang penuh kesabaran. Ia menjelaskan konsep secara perlahan dan memastikan kamu benar-benar memahaminya sebelum melanjutkan.',
      color: AppColors.primaryContainer,
      iconData: Icons.nights_stay_rounded,
    ),
    _CompanionData(
      name: 'Nova',
      personality: 'Energik & Antusias',
      description:
          'Nova membawa semangat belajar yang luar biasa! Ia akan memotivasimu dengan tantangan menarik dan pujian yang tulus.',
      color: AppColors.secondary,
      iconData: Icons.bolt_rounded,
    ),
    _CompanionData(
      name: 'Sage',
      personality: 'Analitis & Logis',
      description:
          'Sage adalah master pemecahan masalah. Ia mengajarkan cara berpikir sistematis dan pendekatan ilmiah dalam memahami setiap topik.',
      color: AppColors.tertiary,
      iconData: Icons.psychology_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background glow
          Positioned(
            top: 100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _companions[_selectedIndex].color.withOpacity(0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppConstants.containerPaddingMobile),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pilih Pendampingmu',
                        style: AppTypography.headlineLgMobile,
                      ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2),
                      const SizedBox(height: AppConstants.space1),
                      Text(
                        'Setiap companion punya gaya belajar yang berbeda',
                        style: AppTypography.bodyMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ).animate().fadeIn(delay: 100.ms, duration: 600.ms),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.containerPaddingMobile,
                    ),
                    itemCount: _companions.length,
                    itemBuilder: (context, index) {
                      final companion = _companions[index];
                      final isSelected = _selectedIndex == index;

                      return GestureDetector(
                        onTap: () => setState(() => _selectedIndex = index),
                        child: AnimatedContainer(
                          duration: AppConstants.durationMedium,
                          margin: const EdgeInsets.only(bottom: AppConstants.space2),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? companion.color.withOpacity(0.1)
                                : AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isSelected
                                  ? companion.color.withOpacity(0.5)
                                  : Colors.white.withOpacity(0.08),
                              width: isSelected ? 1.5 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: companion.color.withOpacity(0.2),
                                      blurRadius: 20,
                                      spreadRadius: 0,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      companion.color.withOpacity(0.4),
                                      companion.color.withOpacity(0.1),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: companion.color.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Icon(
                                  companion.iconData,
                                  color: companion.color,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          companion.name,
                                          style: AppTypography.headlineSm,
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: companion.color.withOpacity(0.15),
                                            borderRadius: BorderRadius.circular(
                                                AppConstants.radiusFull),
                                          ),
                                          child: Text(
                                            companion.personality,
                                            style: AppTypography.labelMd.copyWith(
                                              color: companion.color,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      companion.description,
                                      style: AppTypography.bodySm.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check_circle_rounded,
                                  color: companion.color,
                                  size: 24,
                                ),
                            ],
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(delay: (index * 100).ms, duration: 500.ms)
                          .slideX(begin: 0.1);
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(AppConstants.containerPaddingMobile),
                  child: ElevatedButton(
                    onPressed: () => context.goNamed(AppRoute.home.name),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimary,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusFull),
                      ),
                    ),
                    child: Text(
                      'Mulai dengan ${_companions[_selectedIndex].name}',
                      style: AppTypography.bodyMd.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompanionData {
  final String name;
  final String personality;
  final String description;
  final Color color;
  final IconData iconData;

  const _CompanionData({
    required this.name,
    required this.personality,
    required this.description,
    required this.color,
    required this.iconData,
  });
}
