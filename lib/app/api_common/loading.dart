
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../commons/all.dart';

class Loading {

  static const Color navy = Color(0xFF040A26);
  static const Color navyLight = Color(0xFF0C1A4A);
  static const Color orange = Color(0xFFFF6A00);

  static void init() {
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorWidget =  OrbitLoader()
      ..indicatorSize = 100.0
      ..backgroundColor = Colors.transparent
      ..indicatorColor = orange
      ..progressColor = orange
      ..textColor = navy
      ..maskColor = navy.withOpacity(0.15)
      ..boxShadow = []
      ..userInteractions = false
      ..dismissOnTap = false;
  }

  static void show() {
    EasyLoading.show(
      maskType: EasyLoadingMaskType.custom,
      dismissOnTap: false,
    );
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }
}

// ORBIT LOADER

class OrbitLoader extends StatefulWidget {
  const OrbitLoader({super.key});

  @override
  State<OrbitLoader> createState() => _OrbitLoaderState();
}

class _OrbitLoaderState extends State<OrbitLoader>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110,
      height: 110,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return CustomPaint(
            painter: OrbitPainter(
              progress: controller.value,
            ),
          );
        },
      ),
    );
  }
}

// ORBIT ANIMATION PAINTER

class OrbitPainter extends CustomPainter {

  final double progress;

  static const Color navy = Color(0xFF040A26);
  static const Color navyLight = Color(0xFF0C1A4A);
  static const Color orange = Color(0xFFFF6A00);

  OrbitPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    const orbitRadius = 39.0;

    // Orbit Ring
    canvas.drawCircle(
      center,
      orbitRadius,
      Paint()
        ..color = navyLight.withOpacity(0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Center Glow
    canvas.drawCircle(
      center,
      20,
      Paint()
        ..color = orange.withOpacity(0.35)
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          16,
        ),
    );

    // Center Sphere
    canvas.drawCircle(
      center,
      15,
      Paint()
        ..shader = const RadialGradient(
          colors: [
            Color(0xFFFFA04D),
            orange,
            navyLight,
          ],
        ).createShader(
          Rect.fromCircle(
            center: center,
            radius: 15,
          ),
        ),
    );

    // Rotating Particles
    for (int i = 0; i < 3; i++) {

      final angle =
          progress * 2 * math.pi +
              i * 2 * math.pi / 3;

      final particle = Offset(
        center.dx + orbitRadius * math.cos(angle),
        center.dy + orbitRadius * math.sin(angle),
      );

      final radius = i == 0 ? 6.5 : 5.0;

      // Particle Glow
      canvas.drawCircle(
        particle,
        radius + 3,
        Paint()
          ..color = orange.withOpacity(0.45)
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.normal,
            8,
          ),
      );

      // Particle Gradient
      canvas.drawCircle(
        particle,
        radius,
        Paint()
          ..shader = const LinearGradient(
            colors: [
              Color(0xFFFFA04D),
              orange,
              Color(0xFFCC4F00),
            ],
          ).createShader(
            Rect.fromCircle(
              center: particle,
              radius: radius,
            ),
          ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant OrbitPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
