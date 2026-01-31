import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _particleController;
  
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _textOpacity;

  final List<CircuitParticle> _particles = List.generate(60, (index) => CircuitParticle());

  @override
  void initState() {
    super.initState();

    // Main Sequence Controller
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    // Continuous Particle Loop
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Logo Animations
    _logoScale = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );
    
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    // Text Animations
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.4, 0.8, curve: Curves.easeIn),
      ),
    );

    _startSequence();
  }

  void _startSequence() {
    _mainController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), // Deepest Black
      body: Stack(
        children: [
          // Background Particles (Canvas)
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _particleController,
              builder: (context, child) {
                return CustomPaint(
                  painter: CircuitParticlePainter(
                    particles: _particles,
                    progress: _particleController.value,
                  ),
                );
              },
            ),
          ),

          // Centered Content
          HeightControl(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Logo Section
                FadeTransition(
                  opacity: _logoOpacity,
                  child: ScaleTransition(
                    scale: _logoScale,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.cyanAccent.withOpacity(0.15),
                            blurRadius: 60,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/hex_circuit.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                // 2. Text Section
                FadeTransition(
                  opacity: _textOpacity,
                  child: Shimmer.fromColors(
                    baseColor: Colors.white,
                    highlightColor: Colors.cyanAccent.withOpacity(0.5),
                    period: const Duration(seconds: 4), // Slow shimmer
                    child: const Text(
                      'SMART ANALYZER',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w100, // Thin
                        letterSpacing: 10.0, // Wide spacing
                        color: Colors.white,
                        fontFamily: 'Roboto', 
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Utility to ensure content is vertically centered on screen
class HeightControl extends StatelessWidget {
  final Widget child;
  const HeightControl({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Center(child: child);
  }
}

// ---------------------------------------------------------------------------
// Particle System
// ---------------------------------------------------------------------------

class CircuitParticle {
  double x;
  double y;
  double speed;
  double angle;
  double size;
  double opacity;

  CircuitParticle()
      : x = Random().nextDouble(),
        y = Random().nextDouble(),
        speed = Random().nextDouble() * 0.2 + 0.05,
        angle = Random().nextDouble() * 2 * pi,
        size = Random().nextDouble() * 2 + 1,
        opacity = Random().nextDouble() * 0.5 + 0.1;
}

class CircuitParticlePainter extends CustomPainter {
  final List<CircuitParticle> particles;
  final double progress;

  CircuitParticlePainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyan.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    // Connect close particles with lines
    final linePaint = Paint()
      ..color = Colors.cyan.withOpacity(0.1)
      ..strokeWidth = 0.5;

    for (var i = 0; i < particles.length; i++) {
      var p = particles[i];
      
      // Update position based on simplified time step simulation for visual effect
      // In a real game loop we'd use dt, but here we just project based on t
      // Actually, let's just draw them static-ish but drifting
      double dx = cos(p.angle) * p.speed * 0.002;
      double dy = sin(p.angle) * p.speed * 0.002;
      
      // Wrap around
      p.x = (p.x + dx) % 1.0;
      p.y = (p.y + dy) % 1.0;
      if (p.x < 0) p.x += 1.0;
      if (p.y < 0) p.y += 1.0;

      final offset = Offset(p.x * size.width, p.y * size.height);

      // Draw particle
      canvas.drawCircle(offset, p.size, paint..color = Colors.cyan.withOpacity(p.opacity));

      // Draw connections
      for (var j = i + 1; j < particles.length; j++) {
        var p2 = particles[j];
        final offset2 = Offset(p2.x * size.width, p2.y * size.height);
        final dist = (offset - offset2).distance;

        if (dist < 100) {
           // Fade line based on distance
           final lineOpacity = (1.0 - (dist / 100)) * 0.15;
           canvas.drawLine(offset, offset2, linePaint..color = Colors.cyan.withOpacity(lineOpacity));
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CircuitParticlePainter oldDelegate) => true;
}
