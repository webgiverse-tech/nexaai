import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const List<_ServiceItem> _services = [
    _ServiceItem(
      icon: Icons.smart_toy_outlined,
      title: 'Automatisation IA',
      description:
          'Automatisez vos workflows répétitifs avec des agents IA intelligents et autonomes.',
      color: AppColors.electricBlue,
    ),
    _ServiceItem(
      icon: Icons.support_agent_rounded,
      title: 'Assistant Virtuel',
      description:
          'Déployez un assistant virtuel personnalisé, disponible 24h/24 pour vos clients.',
      color: AppColors.cyan,
    ),
    _ServiceItem(
      icon: Icons.record_voice_over_outlined,
      title: 'Assistant Vocal',
      description:
          'Créez des expériences vocales naturelles grâce à nos moteurs NLP avancés.',
      color: AppColors.violet,
    ),
    _ServiceItem(
      icon: Icons.chat_bubble_outline_rounded,
      title: 'Chatbot Intelligent',
      description:
          'Intégrez un chatbot contextuel sur vos canaux digitaux en quelques minutes.',
      color: AppColors.neonPurple,
    ),
    _ServiceItem(
      icon: Icons.analytics_outlined,
      title: 'Analyse & Insights',
      description:
          'Transformez vos données en décisions stratégiques avec des dashboards IA.',
      color: AppColors.success,
    ),
    _ServiceItem(
      icon: Icons.api_outlined,
      title: 'Intégrations API',
      description:
          'Connectez NexaAI à vos outils existants via des API REST et webhooks robustes.',
      color: AppColors.warning,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.violet.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.violet.withOpacity(0.25)),
            ),
            child: Text(
              'Nos solutions',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.neonPurple,
                letterSpacing: 0.5,
              ),
            ),
          ).animate().fadeIn(duration: 500.ms),

          const SizedBox(height: 16),

          Text(
            AppStrings.servicesTitle,
            style: Theme.of(context).textTheme.headlineLarge,
          ).animate().fadeIn(delay: 100.ms, duration: 500.ms),

          const SizedBox(height: 8),

          Text(
            AppStrings.servicesSubtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

          const SizedBox(height: 28),

          // Services grid
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: _services.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _ServiceCard(
                service: _services[index],
                index: index,
              );
            },
          ),

          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final _ServiceItem service;
  final int index;

  const _ServiceCard({required this.service, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: service.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: service.color.withOpacity(0.25)),
            ),
            child: Icon(service.icon, color: service.color, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  service.description,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.textMuted,
            size: 14,
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 100 * index),
          duration: 400.ms,
        )
        .slideX(
          begin: -0.05,
          end: 0,
          delay: Duration(milliseconds: 100 * index),
          duration: 400.ms,
        );
  }
}

class _ServiceItem {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}
