import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/config/image_config.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../gen_l10n/app_localizations.dart';

/// Splash élégant — fond doux, typo raffinée, animations légères.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future.delayed(const Duration(milliseconds: 3000));
    if (!mounted) return;
    context.go(AppRoutes.main);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFBF7),
              Color(0xFFF8F2EC),
              Color(0xFFF0E8E0),
            ],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Cercles décoratifs doux
            Positioned(
              top: -80,
              right: -80,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFE8DDD4).withValues(alpha: 0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -60,
              left: -60,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFE5D9CF).withValues(alpha: 0.5),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Contenu principal
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 2),
                    // Icône de l'application
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        ImageConfig.appIcon,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1, 1),
                          curve: Curves.easeOutCubic,
                        ),
                    const SizedBox(height: 24),
                    // Logo IMASITI — typographie luxe
                    Text(
                      AppConstants.appName.toUpperCase(),
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 38,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 6,
                        height: 1.1,
                        color: const Color(0xFF1A1A1A),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 700.ms)
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          curve: Curves.easeOutCubic,
                          duration: 700.ms,
                        ),
                    const SizedBox(height: 12),
                    Container(
                      width: 48,
                      height: 2,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2C).withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 500.ms)
                        .scaleX(begin: 0, end: 1, curve: Curves.easeOutCubic),
                    const SizedBox(height: 20),
                    Text(
                      AppLocalizations.of(context)!.appTagline,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1.8,
                        color: const Color(0xFF5C5C5C),
                      ),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(delay: 500.ms, duration: 600.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    const Spacer(flex: 2),
                    // Loader minimaliste
                    _ElegantLoader(controller: _pulseController)
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 500.ms),
                    const SizedBox(height: 56),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ElegantLoader extends StatelessWidget {
  const _ElegantLoader({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (i) {
            final delay = i * 0.15;
            final t = (controller.value + delay) % 1.0;
            final dotOpacity = 0.3 + 0.5 * (1 - (t - 0.5).abs() * 2).clamp(0.0, 1.0);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF2C2C2C).withValues(alpha: dotOpacity),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
