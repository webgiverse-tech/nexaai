import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../../features/auth/providers/auth_provider.dart';
import '../../../shared/widgets/gradient_button.dart';
import '../../../shared/widgets/snackbar_helper.dart';
import 'widgets/service_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final userName = authState.user?.name ?? 'Utilisateur';
    final userEmail = authState.user?.email ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Ambient glow
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.violet.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // App bar
                SliverToBoxAdapter(
                  child: _buildTopBar(context, ref, userName, userEmail),
                ),

                // Welcome section
                SliverToBoxAdapter(
                  child: _buildWelcomeSection(context, userName),
                ),

                // Stats row
                SliverToBoxAdapter(
                  child: _buildStatsRow(),
                ),

                // Section title
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                    child: Text(
                      'Vos services IA',
                      style: Theme.of(context).textTheme.titleLarge,
                    ).animate().fadeIn(delay: 300.ms, duration: 400.ms),
                  ),
                ),

                // Services grid
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.88,
                    ),
                    delegate: SliverChildListDelegate(
                      _buildServiceCards(context),
                    ),
                  ),
                ),

                // Quick actions
                SliverToBoxAdapter(
                  child: _buildQuickActions(context, ref),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: 40),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    WidgetRef ref,
    String userName,
    String userEmail,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'NexaAI',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),

          // User menu
          GestureDetector(
            onTap: () => _showUserMenu(context, ref),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.surfaceElevated,
                child: Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.electricBlue,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildWelcomeSection(BuildContext context, String userName) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour, ${_firstName(userName)} 👋',
            style: Theme.of(context).textTheme.headlineLarge,
          ).animate().fadeIn(delay: 100.ms, duration: 500.ms).slideY(
                begin: 0.2,
                end: 0,
                delay: 100.ms,
                duration: 500.ms,
              ),
          const SizedBox(height: 8),
          Text(
            'Votre espace intelligence artificielle est actif\net prêt à l\'emploi.',
            style: Theme.of(context).textTheme.bodyMedium,
          ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F1A2E), Color(0xFF111E35)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _DashStat(
              value: '0',
              label: 'Agents actifs',
              icon: Icons.smart_toy_outlined,
              color: AppColors.electricBlue),
          Container(width: 1, height: 40, color: AppColors.border),
          _DashStat(
              value: '0',
              label: 'Automatisations',
              icon: Icons.bolt_rounded,
              color: AppColors.cyan),
          Container(width: 1, height: 40, color: AppColors.border),
          _DashStat(
              value: '0',
              label: 'Requêtes',
              icon: Icons.bar_chart_rounded,
              color: AppColors.neonPurple),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideY(
          begin: 0.1,
          end: 0,
          delay: 200.ms,
          duration: 500.ms,
        );
  }

  List<Widget> _buildServiceCards(BuildContext context) {
    const cards = [
      (
        icon: Icons.smart_toy_outlined,
        title: 'Automatisation IA',
        subtitle: 'Workflows intelligents',
        color: AppColors.electricBlue,
        badge: 'Actif',
      ),
      (
        icon: Icons.support_agent_rounded,
        title: 'Assistant Virtuel',
        subtitle: 'Chat & support IA',
        color: AppColors.cyan,
        badge: 'Nouveau',
      ),
      (
        icon: Icons.record_voice_over_outlined,
        title: 'Assistant Vocal',
        subtitle: 'Interactions vocales',
        color: AppColors.violet,
        badge: '',
      ),
      (
        icon: Icons.chat_bubble_outline_rounded,
        title: 'Chatbot',
        subtitle: 'Support intelligent',
        color: AppColors.neonPurple,
        badge: '',
      ),
      (
        icon: Icons.analytics_outlined,
        title: 'Analytics IA',
        subtitle: 'Données & insights',
        color: AppColors.success,
        badge: '',
      ),
      (
        icon: Icons.api_outlined,
        title: 'Intégrations',
        subtitle: 'API & connecteurs',
        color: AppColors.warning,
        badge: '',
      ),
    ];

    return cards.asMap().entries.map((entry) {
      final i = entry.key;
      final card = entry.value;
      return DashboardServiceCard(
        icon: card.icon,
        title: card.title,
        subtitle: card.subtitle,
        accentColor: card.color,
        badge: card.badge,
      )
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: 300 + 60 * i),
            duration: 400.ms,
          )
          .scale(
            begin: const Offset(0.95, 0.95),
            end: const Offset(1, 1),
            delay: Duration(milliseconds: 300 + 60 * i),
            duration: 400.ms,
            curve: Curves.easeOutBack,
          );
    }).toList();
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Actions rapides',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          // Logout button
          GestureDetector(
            onTap: () async {
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) {
                SnackBarHelper.showSuccess(
                    context, 'Vous avez été déconnecté.');
                context.go(AppRoutes.landing);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.error.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    'Se déconnecter',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 700.ms, duration: 400.ms),
        ],
      ),
    );
  }

  void _showUserMenu(BuildContext context, WidgetRef ref) {
    final authState = ref.read(authProvider);
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              authState.user?.name ?? 'Utilisateur',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              authState.user?.email ?? '',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 24),
            Divider(color: AppColors.border),
            const SizedBox(height: 16),

            GradientButton(
              label: 'Se déconnecter',
              gradientColors: [AppColors.error, Color(0xFFFF6B8A)],
              onPressed: () async {
                Navigator.pop(ctx);
                await ref.read(authProvider.notifier).logout();
                if (context.mounted) {
                  context.go(AppRoutes.landing);
                }
              },
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  String _firstName(String fullName) {
    return fullName.split(' ').first;
  }
}

// ── Helper widget ──────────────────────────────────────────────────────────

class _DashStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _DashStat({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
