import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../themes/cyber_theme.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({
    super.key,
    required this.child,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _gridController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _gridController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _gridController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                CyberTheme.deepBlack,
                CyberTheme.darkGrey,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Animated grid pattern
        AnimatedBuilder(
          animation: _gridController,
          builder: (context, child) {
            return CustomPaint(
              size: Size.infinite,
              painter: GridPainter(
                progress: _gridController.value,
                pulseValue: _pulseController.value,
              ),
            );
          },
        ),
        // Gradient overlay
        Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0.3, -0.3),
              radius: 1.2,
              colors: [
                CyberTheme.neonPurple.withValues(alpha: 0.08),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // Secondary gradient
        Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-0.3, 0.5),
              radius: 1.0,
              colors: [
                CyberTheme.neonCyan.withValues(alpha: 0.05),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // Content
        widget.child,
      ],
    );
  }
}

class GridPainter extends CustomPainter {
  final double progress;
  final double pulseValue;

  GridPainter({
    required this.progress,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = CyberTheme.neonCyan.withValues(alpha: 0.03 + (pulseValue * 0.02))
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const spacing = 50.0;
    final offset = progress * spacing;

    // Draw vertical lines
    for (double x = -offset; x < size.width + spacing; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    // Draw horizontal lines
    for (double y = -offset; y < size.height + spacing; y += spacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    // Draw some random nodes
    final random = math.Random(42);
    final nodePaint = Paint()
      ..color = CyberTheme.neonGreen.withValues(alpha: 0.1 + (pulseValue * 0.05))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 20; i++) {
      final x = (random.nextDouble() * size.width / spacing).floor() * spacing + offset % spacing;
      final y = (random.nextDouble() * size.height / spacing).floor() * spacing + offset % spacing;
      final radius = 2.0 + random.nextDouble() * 3;
      
      canvas.drawCircle(
        Offset(x, y),
        radius,
        nodePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

