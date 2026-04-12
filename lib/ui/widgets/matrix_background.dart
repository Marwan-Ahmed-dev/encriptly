import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

import '../../core/theme.dart';

class MatrixBackground extends StatefulWidget {
  final Widget child;

  const MatrixBackground({super.key, required this.child});

  @override
  State<MatrixBackground> createState() => _MatrixBackgroundState();
}

class _MatrixBackgroundState extends State<MatrixBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  late List<_Orb> _orbs;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
    
    _orbs = List.generate(5, (index) => _Orb(_random));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Stack(
      children: [
        Container(color: AppTheme.backgroundDark),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _OrbPainter(_orbs, _controller.value),
                size: size,
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _Orb {
  double x;
  double y;
  double radius;
  Color color;
  double speedX;
  double speedY;

  _Orb(Random random)
      : x = random.nextDouble(),
        y = random.nextDouble(),
        radius = 80 + random.nextDouble() * 100,
        speedX = (random.nextDouble() - 0.5) * 0.05,
        speedY = (random.nextDouble() - 0.5) * 0.05,
        color = [
          AppTheme.neonGreen.withValues(alpha: 0.6),
          AppTheme.neonBlue.withValues(alpha: 0.6),
          AppTheme.neonPurple.withValues(alpha: 0.5),
        ][random.nextInt(3)];
}

class _OrbPainter extends CustomPainter {
  final List<_Orb> orbs;
  final double progress;

  _OrbPainter(this.orbs, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    for (var orb in orbs) {
      double px = (orb.x + (orb.speedX * progress * 10)) % 1.0;
      double py = (orb.y + (orb.speedY * progress * 10)) % 1.0;
      
      if (px < 0) px += 1.0;
      if (py < 0) py += 1.0;

      final paint = Paint()
        ..color = orb.color
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 25);

      canvas.drawCircle(
        Offset(px * size.width, py * size.height),
        orb.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
