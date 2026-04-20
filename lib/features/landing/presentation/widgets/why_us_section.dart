import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class WhyUsSection extends StatelessWidget {
  const WhyUsSection({super.key});

  static const List<_Reason> _reasons = [
    _Reason(
      icon: Icons.bolt_rounded,
      title: 'Déploiement ultra-rapide',
      description: 'De l\'idée à la production en moins de 48h.',
    ),
    _Reason(
      icon: Icons.security_rounded,
      title: 'Sécurité enterprise',
      description: 'Chiffrement de bout en bout, conformité RGPD.',
    ),
    _Reason(
      icon: Icons.tune_rounded,
      title: 'Entièrement personnalisable',
      description:
          'Adaptez chaque brique IA à vos processus métier spécifiques.',
    ),
    _Reason(
      icon: Icons.headset_mic_rounded,
      title: 'Support dédié 24/7',
      description:
          'Une équipe d\'experts IA à votre disposition à tout moment.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.whyUsTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 24),
          ..._reasons.asMap().entries.map((entry) {
            final index = entry.key;
            final reason = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(reason.icon, color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reason.title,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          reason.description,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(
                  delay: Duration(milliseconds: 150 * index),
                  duration: 400.ms,
                )
                .slideX(
                  begin: -0.05,
                  end: 0,
                  delay: Duration(milliseconds: 150 * index),
                  duration: 400.ms,
                );
          }),
        ],
      ),
    );
  }
}

class _Reason {
  final IconData icon;
  final String title;
  final String description;

  const _Reason({
    required this.icon,
    required this.title,
    required this.description,
  });
}
