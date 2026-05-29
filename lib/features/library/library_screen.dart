import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/widgets/glass_card.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedSubjectIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<String> _subjects = [
    'Semua',
    'Matematika',
    'Fisika',
    'Kimia',
    'Sejarah',
    'Pemrograman',
  ];

  final List<_StudyMaterial> _materials = [
    _StudyMaterial(
      title: 'Kalkulus Diferensial',
      subject: 'Matematika',
      type: 'Ringkasan',
      duration: '25 menit',
      icon: Icons.calculate_rounded,
      color: AppColors.primaryContainer,
    ),
    _StudyMaterial(
      title: 'Hukum Newton I, II, III',
      subject: 'Fisika',
      type: 'Video',
      duration: '18 menit',
      icon: Icons.science_rounded,
      color: AppColors.secondary,
    ),
    _StudyMaterial(
      title: 'Tabel Periodik Unsur',
      subject: 'Kimia',
      type: 'Referensi',
      duration: '10 menit',
      icon: Icons.biotech_rounded,
      color: AppColors.tertiary,
    ),
    _StudyMaterial(
      title: 'Revolusi Industri 4.0',
      subject: 'Sejarah',
      type: 'Artikel',
      duration: '30 menit',
      icon: Icons.history_edu_rounded,
      color: AppColors.onPrimaryContainer,
    ),
    _StudyMaterial(
      title: 'Algoritma & Struktur Data',
      subject: 'Pemrograman',
      type: 'Tutorial',
      duration: '45 menit',
      icon: Icons.code_rounded,
      color: AppColors.primaryFixed,
    ),
    _StudyMaterial(
      title: 'Integral Tentu & Tak Tentu',
      subject: 'Matematika',
      type: 'Latihan Soal',
      duration: '40 menit',
      icon: Icons.calculate_rounded,
      color: AppColors.primaryContainer,
    ),
  ];

  List<_StudyMaterial> get _filteredMaterials {
    if (_selectedSubjectIndex == 0) return _materials;
    return _materials
        .where((m) => m.subject == _subjects[_selectedSubjectIndex])
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.background,
            pinned: true,
            expandedHeight: 140,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(
                left: AppConstants.containerPaddingMobile,
                bottom: 16,
              ),
              title: Text(
                'Study Library',
                style: AppTypography.headlineMd,
              ),
              background: Container(color: AppColors.background),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.containerPaddingMobile,
              ),
              child: Column(
                children: [
                  // Search
                  TextField(
                    controller: _searchController,
                    style: AppTypography.bodyMd,
                    decoration: InputDecoration(
                      hintText: 'Cari materi pelajaran...',
                      prefixIcon: const Icon(Icons.search_rounded, color: AppColors.onSurfaceVariant),
                      filled: true,
                      fillColor: AppColors.surfaceContainerHigh,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ).animate().fadeIn(duration: 400.ms),

                  const SizedBox(height: AppConstants.space2),

                  // Subject filter
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _subjects.length,
                      itemBuilder: (context, index) {
                        final isSelected = _selectedSubjectIndex == index;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedSubjectIndex = index),
                          child: AnimatedContainer(
                            duration: AppConstants.durationMedium,
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryContainer
                                  : AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(
                                  AppConstants.radiusFull),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primaryContainer
                                    : Colors.white.withOpacity(0.08),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              _subjects[index],
                              style: AppTypography.bodySm.copyWith(
                                color: isSelected
                                    ? AppColors.onPrimary
                                    : AppColors.onSurfaceVariant,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ).animate().fadeIn(delay: 100.ms, duration: 400.ms),

                  const SizedBox(height: AppConstants.space2),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.containerPaddingMobile,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final material = _filteredMaterials[index];
                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppConstants.elementGap),
                    child: GlassCard(
                      onTap: () {},
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: material.color.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(material.icon,
                                color: material.color, size: 26),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  material.title,
                                  style: AppTypography.bodyMd.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color:
                                            material.color.withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(
                                            AppConstants.radiusFull),
                                      ),
                                      child: Text(
                                        material.type,
                                        style: AppTypography.labelMd.copyWith(
                                          color: material.color,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Icon(Icons.access_time_rounded,
                                        size: 12,
                                        color: AppColors.onSurfaceVariant),
                                    const SizedBox(width: 4),
                                    Text(
                                      material.duration,
                                      style: AppTypography.labelMd,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.bookmark_border_rounded,
                            color: AppColors.onSurfaceVariant,
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: (index * 80).ms, duration: 400.ms)
                      .slideX(begin: 0.05);
                },
                childCount: _filteredMaterials.length,
              ),
            ),
          ),

          const SliverPadding(
            padding: EdgeInsets.only(bottom: AppConstants.space4),
          ),
        ],
      ),
    );
  }
}

class _StudyMaterial {
  final String title;
  final String subject;
  final String type;
  final String duration;
  final IconData icon;
  final Color color;

  const _StudyMaterial({
    required this.title,
    required this.subject,
    required this.type,
    required this.duration,
    required this.icon,
    required this.color,
  });
}
