import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/theme.dart';

class AppLoader extends StatefulWidget {
  const AppLoader({super.key});

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final double scale =
              1.0 +
              (0.3 *
                  math.sin(_controller.value * 2 * math.pi));

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(_controller.value * 2 * math.pi)
              ..scale(scale),
            alignment: Alignment.center,
            child: Stack(
              alignment: Alignment.center,
              children: List.generate(3, (index) {
                final double phase =
                    (index * math.pi / 1.5) + (_controller.value * 2 * math.pi);
                final double opacity =
                    0.5 + (0.3 * math.sin(phase));

                return Transform.scale(
                  scale: 0.7 + (0.3 * math.sin(phase)),

                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.transparent,

                      border: Border.all(
                        color: AppColors.white.withOpacity(opacity),
                        width: 1.5,
                      ),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary.withOpacity(opacity * 0.4),

                          AppColors.primary.withOpacity(0.0),

                        ],
                        stops: const [0.0, 0.7],
                      ),

                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
