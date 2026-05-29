import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';

/// AI Companion orb yang berpulse dengan glow lavender
class CompanionOrb extends StatefulWidget {
  final double size;
  final bool isActive;
  final VoidCallback? onTap;

  const CompanionOrb({
    super.key,
    this.size = 80,
    this.isActive = false,
    this.onTap,
  });

  @override
  State<CompanionOrb> createState() => _CompanionOrbState();
}

class _CompanionOrbState extends State<CompanionOrb>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _glowAnimation,
        builder: (context, child) {
          return Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  AppColors.primaryFixed,
                  AppColors.primaryFixedDim,
                  AppColors.inversePrimary,
                ],
                stops: [0.2, 0.6, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryContainer.withOpacity(
                    _glowAnimation.value * 0.6,
                  ),
                  blurRadius: widget.size * 0.8,
                  spreadRadius: widget.size * 0.1,
                ),
                BoxShadow(
                  color: AppColors.secondary.withOpacity(
                    _glowAnimation.value * 0.3,
                  ),
                  blurRadius: widget.size * 0.5,
                  spreadRadius: widget.size * 0.05,
                ),
              ],
            ),
            child: Icon(
              Icons.auto_awesome,
              color: Colors.white.withOpacity(0.9),
              size: widget.size * 0.4,
            ),
          );
        },
      ),
    )
        .animate()
        .fadeIn(duration: 800.ms)
        .scale(begin: const Offset(0.8, 0.8), curve: Curves.elasticOut);
  }
}
