import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/gradient_button.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),

          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.electricBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border:
                  Border.all(color: AppColors.electricBlue.withOpacity(0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.cyan,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Plateforme IA #1 pour les entreprises',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.cyan,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 600.ms).slideY(
                begin: 0.3,
                end: 0,
                duration: 600.ms,
                curve: Curves.easeOutCubic,
              ),

          const SizedBox(height: 24),

          // Title
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.primaryGradient.createShader(bounds),
            blendMode: BlendMode.srcIn,
            child: Text(
              AppStrings.heroTitle,
              style: GoogleFonts.inter(
                fontSize: 46,
                fontWeight: FontWeight.w900,
                height: 1.1,
                letterSpacing: -2,
              ),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 700.ms).slideY(
                begin: 0.3,
                end: 0,
                delay: 200.ms,
                duration: 700.ms,
                curve: Curves.easeOutCubic,
              ),

          const SizedBox(height: 20),

          // Subtitle
          Text(
            AppStrings.heroSubtitle,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.textSecondary,
              height: 1.65,
              fontWeight: FontWeight.w400,
            ),
          )
              .animate()
              .fadeIn(delay: 400.ms, duration: 600.ms)
              .slideY(begin: 0.2, end: 0, delay: 400.ms, duration: 600.ms),

          const SizedBox(height: 36),

          // CTA Buttons
          Column(
            children: [
              GradientButton(
                label: AppStrings.heroCta,
                icon: Icons.rocket_launch_outlined,
                onPressed: () => context.go(AppRoutes.register),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 54),
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  foregroundColor: AppColors.textSecondary,
                ),
                icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                label: Text(
                  AppStrings.heroCtaSecondary,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(delay: 600.ms, duration: 600.ms)
              .slideY(begin: 0.2, end: 0, delay: 600.ms, duration: 600.ms),

          const SizedBox(height: 40),

          // Stats row
          _buildStatsRow().animate().fadeIn(delay: 800.ms, duration: 600.ms),

          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _StatItem(value: '500+', label: 'Entreprises'),
        _divider(),
        _StatItem(value: '10M+', label: 'Automatisations'),
        _divider(),
        _StatItem(value: '99.9%', label: 'Uptime'),
      ],
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: AppColors.border,
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
