import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/gradient_button.dart';
import '../../../shared/widgets/snackbar_helper.dart';
import '../providers/auth_provider.dart';
import 'widgets/auth_text_field.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    await ref.read(authProvider.notifier).login(
          _emailController.text.trim(),
          _passwordController.text,
        );

    if (!mounted) return;

    final authState = ref.read(authProvider);
    if (authState.status == AuthStatus.error) {
      SnackBarHelper.showError(
          context, authState.errorMessage ?? AppStrings.errorGeneric);
    }
    // La redirection vers /dashboard est gérée par go_router redirect
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final isLoading = authState.status == AuthStatus.loading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Back button
              GestureDetector(
                onTap: () => context.go(AppRoutes.landing),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textSecondary,
                    size: 16,
                  ),
                ),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 40),

              // Header
              _buildHeader(),

              const SizedBox(height: 40),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AuthTextField(
                      label: AppStrings.email,
                      hint: 'vous@exemple.com',
                      controller: _emailController,
                      focusNode: _emailFocus,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icons.email_outlined,
                      validator: Validators.validateEmail,
                      onFieldSubmitted: () => _passwordFocus.requestFocus(),
                    ).animate().fadeIn(delay: 300.ms, duration: 400.ms).slideY(
                          begin: 0.2,
                          end: 0,
                          delay: 300.ms,
                          duration: 400.ms,
                        ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      label: AppStrings.password,
                      controller: _passwordController,
                      focusNode: _passwordFocus,
                      isPassword: true,
                      prefixIcon: Icons.lock_outline_rounded,
                      textInputAction: TextInputAction.done,
                      validator: Validators.validatePassword,
                      onFieldSubmitted: _submit,
                    ).animate().fadeIn(delay: 400.ms, duration: 400.ms).slideY(
                          begin: 0.2,
                          end: 0,
                          delay: 400.ms,
                          duration: 400.ms,
                        ),
                    const SizedBox(height: 32),
                    GradientButton(
                      label: AppStrings.loginButton,
                      onPressed: isLoading ? null : _submit,
                      isLoading: isLoading,
                    ).animate().fadeIn(delay: 500.ms, duration: 400.ms),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Register link
              Center(
                child: RichText(
                  text: TextSpan(
                    text: AppStrings.noAccount,
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                    children: [
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () => context.go(AppRoutes.register),
                          child: Text(
                            AppStrings.signUp,
                            style: GoogleFonts.inter(
                              color: AppColors.electricBlue,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 600.ms, duration: 400.ms),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.electricBlue.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.electricBlue.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome,
                  color: AppColors.electricBlue, size: 14),
              const SizedBox(width: 6),
              Text(
                'NexaAI',
                style: GoogleFonts.inter(
                  color: AppColors.electricBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Text(
          'Bon retour 👋',
          style: Theme.of(context).textTheme.displayMedium,
        ),

        const SizedBox(height: 8),

        Text(
          'Connectez-vous pour accéder à votre\nespace intelligence artificielle.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    )
        .animate()
        .fadeIn(delay: 100.ms, duration: 500.ms)
        .slideY(begin: 0.2, end: 0, delay: 100.ms, duration: 500.ms);
  }
}
