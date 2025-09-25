import 'dart:math';
import 'package:flutter/material.dart';

import '../home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, a1, a2) => const HomePage(),
            transitionDuration: const Duration(milliseconds: 600),
            transitionsBuilder: (context, animation, _, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOut),
                  ),
                  child: child,
                ),
              );
            },
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = _controller.value;
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final gradient = LinearGradient(
            begin: Alignment(-1.0 + t * 0.6, -1.0),
            end: Alignment(1.0 - t * 0.6, 1.0),
            colors: const [
              Color(0xFF0F172A),
              Color(0xFF0EA5A5),
              Color(0xFF7C3AED),
            ],
          );

          return Stack(
            fit: StackFit.expand,
            children: [
              Container(decoration: BoxDecoration(gradient: gradient)),
              CustomPaint(painter: _TechLinesPainter(progress: t)),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const RadialGradient(
                          colors: [Color(0xFF3B82F6), Color(0xFF7C3AED)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.4),
                            blurRadius: 40,
                            spreadRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.memory,
                          size: 50, color: Colors.white),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      "Sangamesh",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Mobile • Android • iOS • Web • Flutter",
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TechLinesPainter extends CustomPainter {
  final double progress;
  _TechLinesPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withOpacity(0.05 + 0.05 * sin(progress * pi * 3));

    final rng = Random(42);
    for (int i = 0; i < 10; i++) {
      final y = size.height * ((i + 1) / 11);
      final jitter = (sin(progress * pi * (i + 1)) * 0.5 + 0.5);
      final startX =
          rng.nextDouble() * size.width * 0.4 + jitter * size.width * 0.2;
      final endX = size.width * 0.6 +
          rng.nextDouble() * size.width * 0.4 +
          (1 - jitter) * size.width * 0.2;
      canvas.drawLine(
        Offset(startX, y),
        Offset(endX, y + sin(progress * pi * (i + 2)) * 6),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TechLinesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
