import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:async';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/widgets/glass_card.dart';
import '../../shared/widgets/companion_orb.dart';

class FocusRoomScreen extends StatefulWidget {
  const FocusRoomScreen({super.key});

  @override
  State<FocusRoomScreen> createState() => _FocusRoomScreenState();
}

class _FocusRoomScreenState extends State<FocusRoomScreen>
    with SingleTickerProviderStateMixin {
  static const int _defaultMinutes = 25;
  int _totalSeconds = _defaultMinutes * 60;
  int _remainingSeconds = _defaultMinutes * 60;
  bool _isRunning = false;
  bool _isCompleted = false;
  Timer? _timer;

  int _sessionsCompleted = 3;
  String _selectedFocusMode = 'Pomodoro';

  final List<String> _focusModes = ['Pomodoro', 'Deep Work', 'Short Burst'];
  final List<int> _durationOptions = [15, 25, 45, 60];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _isRunning = true;
    _isCompleted = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
          _isCompleted = true;
          _sessionsCompleted++;
        });
      }
    });
    setState(() {});
  }

  void _pauseTimer() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _isCompleted = false;
      _remainingSeconds = _totalSeconds;
    });
  }

  void _setDuration(int minutes) {
    _timer?.cancel();
    setState(() {
      _totalSeconds = minutes * 60;
      _remainingSeconds = minutes * 60;
      _isRunning = false;
      _isCompleted = false;
    });
  }

  String get _timeDisplay {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get _progress => 1 - (_remainingSeconds / _totalSeconds);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Ambient glow when running
          if (_isRunning)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.3),
                    colors: [
                      AppColors.secondary.withOpacity(0.08),
                      Colors.transparent,
                    ],
                    radius: 0.8,
                  ),
                ),
              ),
            ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.containerPaddingMobile,
              ),
              child: Column(
                children: [
                  const SizedBox(height: AppConstants.space2),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Focus Room', style: AppTypography.headlineLgMobile),
                          Text(
                            'Fokus penuh, hasil maksimal',
                            style: AppTypography.bodySm.copyWith(
                                color: AppColors.onSurfaceVariant),
                          ),
                        ],
                      ),
                      // Sessions completed
                      GlassCard(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.local_fire_department_rounded,
                                color: AppColors.secondary, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              '$_sessionsCompleted sesi',
                              style: AppTypography.labelMd.copyWith(
                                  color: AppColors.secondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 500.ms),

                  const SizedBox(height: AppConstants.space3),

                  // Focus mode selector
                  Row(
                    children: _focusModes.map((mode) {
                      final isSelected = _selectedFocusMode == mode;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _selectedFocusMode = mode),
                          child: AnimatedContainer(
                            duration: AppConstants.durationMedium,
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.secondaryContainer
                                  : AppColors.surfaceContainerHigh,
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusMd),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.secondary.withOpacity(0.5)
                                    : Colors.white.withOpacity(0.06),
                              ),
                            ),
                            child: Text(
                              mode,
                              style: AppTypography.labelMd.copyWith(
                                color: isSelected
                                    ? AppColors.secondary
                                    : AppColors.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ).animate().fadeIn(delay: 100.ms, duration: 500.ms),

                  const SizedBox(height: AppConstants.space4),

                  // Timer Circle
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glow effect
                      Container(
                        width: 240,
                        height: 240,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: _isRunning
                              ? [
                                  BoxShadow(
                                    color: AppColors.secondary.withOpacity(0.2),
                                    blurRadius: 60,
                                    spreadRadius: 20,
                                  ),
                                ]
                              : null,
                        ),
                      ),

                      // Progress ring
                      SizedBox(
                        width: 220,
                        height: 220,
                        child: CircularProgressIndicator(
                          value: _progress,
                          strokeWidth: 6,
                          backgroundColor:
                              AppColors.outlineVariant.withOpacity(0.3),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _isCompleted
                                ? AppColors.secondary
                                : AppColors.primaryContainer,
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                      ),

                      // Timer content
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isCompleted)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.secondary,
                              size: 48,
                            )
                          else ...[
                            Text(
                              _timeDisplay,
                              style: AppTypography.headlineXl.copyWith(
                                fontWeight: FontWeight.w700,
                                color: _isRunning
                                    ? AppColors.onSurface
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              _isRunning
                                  ? 'Sedang fokus...'
                                  : _selectedFocusMode,
                              style: AppTypography.bodySm.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                          if (_isCompleted) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Sesi selesai! 🎉',
                              style: AppTypography.headlineSm.copyWith(
                                  color: AppColors.secondary),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms, duration: 600.ms).scale(begin: const Offset(0.9, 0.9)),

                  const SizedBox(height: AppConstants.space3),

                  // Duration quick select
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: _durationOptions.map((min) {
                      final isSelected = _totalSeconds == min * 60;
                      return GestureDetector(
                        onTap: () => _setDuration(min),
                        child: AnimatedContainer(
                          duration: AppConstants.durationMedium,
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryContainer.withOpacity(0.2)
                                : AppColors.surfaceContainerHigh,
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusFull),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryContainer.withOpacity(0.5)
                                  : Colors.white.withOpacity(0.06),
                            ),
                          ),
                          child: Text(
                            '$min m',
                            style: AppTypography.bodySm.copyWith(
                              color: isSelected
                                  ? AppColors.primaryContainer
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ).animate().fadeIn(delay: 300.ms, duration: 500.ms),

                  const SizedBox(height: AppConstants.space3),

                  // Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Reset
                      GestureDetector(
                        onTap: _resetTimer,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                          child: const Icon(
                            Icons.refresh_rounded,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),

                      const SizedBox(width: 20),

                      // Play/Pause
                      GestureDetector(
                        onTap: _isRunning ? _pauseTimer : _startTimer,
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    AppColors.primaryContainer.withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            _isRunning
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: AppColors.onPrimary,
                            size: 36,
                          ),
                        ),
                      ),

                      const SizedBox(width: 20),

                      // Skip
                      GestureDetector(
                        onTap: () => _setDuration(_totalSeconds ~/ 60),
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                          child: const Icon(
                            Icons.skip_next_rounded,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms, duration: 500.ms),

                  const SizedBox(height: AppConstants.space3),

                  // Companion encouragement
                  GlassCard(
                    backgroundColor:
                        AppColors.secondaryContainer.withOpacity(0.3),
                    borderColor: AppColors.secondary.withOpacity(0.2),
                    child: Row(
                      children: [
                        const CompanionOrb(size: 44),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _isRunning
                                ? '"Kamu hebat! Tetap fokus, aku di sini bersamamu 💜"'
                                : '"Siap untuk sesi fokus? Aku akan menemanimu belajar!"',
                            style: AppTypography.bodySm.copyWith(
                              color: AppColors.onSurfaceVariant,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 500.ms, duration: 500.ms),

                  const SizedBox(height: AppConstants.space4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
