import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Overlay de chargement semi-transparent affiché par-dessus un contenu.
class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: AppColors.background.withOpacity(0.6),
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.electricBlue,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
