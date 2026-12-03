import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/font_family.dart';
import '../controllers/splash_controller.dart';

const _navy = Color(0xFF040A26);
const _orange = Color(0xFFFF6A00);

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    controller;
    return const Scaffold(
      backgroundColor: _navy,
      body: _SplashBody(),
    );
  }
}

class _SplashBody extends StatefulWidget {
  const _SplashBody();

  @override
  State<_SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<_SplashBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2500),
  )..forward();

  late final Animation<double> _logoFade = CurvedAnimation(
    parent: _anim,
    curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
  );
  late final Animation<double> _logoScale = Tween<double>(begin: 0.8, end: 1)
      .animate(CurvedAnimation(
    parent: _anim,
    curve: const Interval(0.0, 0.4, curve: Curves.easeOutBack),
  ));
  late final Animation<double> _textFade = CurvedAnimation(
    parent: _anim,
    curve: const Interval(0.3, 0.7, curve: Curves.easeOut),
  );

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Background: rings, lines, dotted wave
        CustomPaint(painter: _BackgroundPainter()),

        SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 5),

              // App logo (B)
              FadeTransition(
                opacity: _logoFade,
                child: ScaleTransition(
                  scale: _logoScale,
                  child: Image.asset(
                    'assets/images/app_icon_foreground.png',
                    width: size.width * 0.60,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.bolt_rounded,
                      size: size.width * 0.3,
                      color: _orange,
                    ),
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.02),

              // Brand name + tagline
              FadeTransition(
                opacity: _textFade,
                child: Column(
                  children: [
                    const _BrandWordmark(),
                    const SizedBox(height: 22),
                    const _Tagline(),
                  ],
                ),
              ),

              const Spacer(flex: 7),

              // Loading bar
              AnimatedBuilder(
                animation: _anim,
                builder: (context, _) {
                  return _LoadingBar(
                    progress: Curves.easeInOut.transform(_anim.value),
                    width: size.width * 0.34,
                  );
                },
              ),
              const SizedBox(height: 14),
              Text(
                'LOADING...',
                style: TextStyle(
                  fontFamily: FontFamily.medium,
                  fontSize: 12,
                  letterSpacing: 4,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
              SizedBox(height: size.height * 0.035),
            ],
          ),
        ),
      ],
    );
  }
}

/// BOOMORA  (doosra O orange ring)
class _BrandWordmark extends StatelessWidget {
  const _BrandWordmark();

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: FontFamily.semiBold,
      fontSize: 42,
      fontWeight: FontWeight.w600,
      letterSpacing: 3,
      color: Colors.white,
      height: 1,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('BO', style: style),
        Container(
          width: 36,
          height: 36,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _orange, width: 6),
          ),
        ),
        Text('MORA', style: style),
      ],
    );
  }
}

class _Tagline extends StatelessWidget {
  const _Tagline();

  @override
  Widget build(BuildContext context) {
    Widget line() => Container(
      width: 28,
      height: 1.2,
      color: _orange.withOpacity(0.85),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        line(),
        const SizedBox(width: 12),
        Text(
          'POWERING POSSIBILITIES',
          style: TextStyle(
            fontFamily: FontFamily.medium,
            fontSize: 15,
            letterSpacing: 2.2,
            color: _orange,
          ),
        ),
        const SizedBox(width: 12),
        line(),
      ],
    );
  }
}

class _LoadingBar extends StatelessWidget {
  const _LoadingBar({required this.progress, required this.width});

  final double progress;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 3,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(3),
      ),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: progress.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            gradient: const LinearGradient(
              colors: [Color(0x66FF6A00), _orange],
            ),
            boxShadow: [
              BoxShadow(
                color: _orange.withOpacity(0.6),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft glow behind logo
    canvas.drawCircle(
      Offset(w / 2, h * 0.38),
      w * 0.6,
      Paint()
        ..shader = RadialGradient(
          colors: [_orange.withOpacity(0.07), Colors.transparent],
        ).createShader(
          Rect.fromCircle(center: Offset(w / 2, h * 0.38), radius: w * 0.6),
        ),
    );

    // Faint concentric rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = _orange.withOpacity(0.06);
    for (final r in [0.32, 0.42, 0.52, 0.62]) {
      canvas.drawCircle(Offset(w / 2, h * 0.38), w * r, ringPaint);
    }

    // Diagonal light streaks (top-right)
    final linePaint = Paint()..strokeWidth = 1.4;
    for (int i = 0; i < 5; i++) {
      linePaint.color = _orange.withOpacity(0.55 - i * 0.09);
      canvas.drawLine(
        Offset(w * (0.70 + i * 0.07), h * (0.14 + i * 0.012)),
        Offset(w * (0.92 + i * 0.07), 0),
        linePaint,
      );
    }

    // Diagonal light streaks (bottom-left)
    for (int i = 0; i < 5; i++) {
      linePaint.color = _orange.withOpacity(0.5 - i * 0.08);
      canvas.drawLine(
        Offset(0, h * (0.985 - i * 0.03)),
        Offset(w * 0.22, h * (0.88 - i * 0.03)),
        linePaint,
      );
    }

    // Dotted wave
    final dotPaint = Paint();
    const layers = 18;
    for (double x = 0; x <= w; x += 4) {
      final t = x / w;
      for (int j = 0; j < layers; j++) {
        final y = h * 0.70 +
            math.sin(t * math.pi * 2.2 + j * 0.16) * h * 0.035 +
            math.sin(t * math.pi * 5 + j * 0.3) * h * 0.008 +
            j * 5.0;
        final fade = 1 - (j / layers);
        dotPaint.color = _orange.withOpacity(0.15 + 0.6 * fade);
        canvas.drawCircle(Offset(x, y), 0.9, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}