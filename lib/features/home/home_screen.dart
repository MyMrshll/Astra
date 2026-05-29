import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../shared/widgets/glass_card.dart';
import '../../shared/widgets/companion_orb.dart';
import '../../shared/widgets/glow_progress_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  final List<_SubjectProgress> _subjects = [
    _SubjectProgress(name: 'Matematika', progress: 0.72, icon: Icons.calculate_rounded, color: AppColors.primaryContainer),
    _SubjectProgress(name: 'Fisika', progress: 0.45, icon: Icons.science_rounded, color: AppColors.secondary),
    _SubjectProgress(name: 'Sejarah', progress: 0.88, icon: Icons.history_edu_rounded, color: AppColors.tertiary),
    _SubjectProgress(name: 'Pemrograman', progress: 0.60, icon: Icons.code_rounded, color: AppColors.onPrimaryContainer),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Ambient glow
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryContainer.withOpacity(0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.containerPaddingMobile,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppConstants.space2),

                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Selamat pagi! 👋',
                                  style: AppTypography.bodySm.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  'Apa yang ingin dipelajari?',
                                  style: AppTypography.headlineLgMobile,
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: CircleAvatar(
                                radius: 22,
                                backgroundColor: AppColors.primaryContainer.withOpacity(0.2),
                                child: const Icon(
                                  Icons.person_rounded,
                                  color: AppColors.primaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ).animate().fadeIn(duration: 600.ms),

                        const SizedBox(height: AppConstants.space3),

                        // AI Companion Banner
                        GestureDetector(
                          onTap: () => context.goNamed(AppRoute.chat.name),
                          child: GlassCard(
                            backgroundColor: AppColors.primaryContainer.withOpacity(0.1),
                            borderColor: AppColors.primaryContainer.withOpacity(0.25),
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                const CompanionOrb(size: 56),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Luna siap membantumu!',
                                        style: AppTypography.bodyMd.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        'Tanya apa saja tentang materi pelajaranmu',
                                        style: AppTypography.bodySm.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: AppColors.primaryContainer,
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.1),

                        const SizedBox(height: AppConstants.space3),

                        // Quick Actions
                        Text(
                          'Menu Cepat',
                          style: AppTypography.headlineSm,
                        ).animate().fadeIn(delay: 300.ms),
                        const SizedBox(height: AppConstants.space2),

                        Row(
                          children: [
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.timer_rounded,
                                label: 'Focus Room',
                                color: AppColors.secondary,
                                onTap: () => context.goNamed(AppRoute.focus.name),
                              ),
                            ),
                            const SizedBox(width: AppConstants.elementGap),
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.menu_book_rounded,
                                label: 'Library',
                                color: AppColors.tertiary,
                                onTap: () => context.goNamed(AppRoute.library.name),
                              ),
                            ),
                            const SizedBox(width: AppConstants.elementGap),
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.quiz_rounded,
                                label: 'Kuis',
                                color: AppColors.primaryContainer,
                                onTap: () {},
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 400.ms, duration: 600.ms),

                        const SizedBox(height: AppConstants.space3),

                        // Progress
                        Text(
                          'Progres Belajarmu',
                          style: AppTypography.headlineSm,
                        ).animate().fadeIn(delay: 500.ms),
                        const SizedBox(height: AppConstants.space2),

                        ..._subjects.asMap().entries.map((entry) {
                          final i = entry.key;
                          final subject = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppConstants.space2),
                            child: GlassCard(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: subject.color.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(subject.icon, color: subject.color, size: 22),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(subject.name, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w600)),
                                            Text(
                                              '${(subject.progress * 100).round()}%',
                                              style: AppTypography.labelMd.copyWith(color: subject.color),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        GlowProgressBar(
                                          value: subject.progress,
                                          color: subject.color,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(delay: (500 + i * 100).ms).slideX(begin: 0.05),
                          );
                        }),

                        const SizedBox(height: AppConstants.space4),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          border: Border(
            top: BorderSide(
              color: Colors.white.withOpacity(0.08),
              width: 1,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentNavIndex,
          onDestinationSelected: (index) {
            setState(() => _currentNavIndex = index);
            switch (index) {
              case 1:
                context.goNamed(AppRoute.chat.name);
                break;
              case 2:
                context.goNamed(AppRoute.library.name);
                break;
              case 3:
                context.goNamed(AppRoute.focus.name);
                break;
            }
          },
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: 'Chat',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Library',
            ),
            NavigationDestination(
              icon: Icon(Icons.timer_outlined),
              selectedIcon: Icon(Icons.timer_rounded),
              label: 'Focus',
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppTypography.labelMd.copyWith(color: color),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubjectProgress {
  final String name;
  final double progress;
  final IconData icon;
  final Color color;

  const _SubjectProgress({
    required this.name,
    required this.progress,
    required this.icon,
    required this.color,
  });
}
