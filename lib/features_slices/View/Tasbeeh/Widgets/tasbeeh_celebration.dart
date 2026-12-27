import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TasbeehCelebration extends StatelessWidget {
  const TasbeehCelebration({
    super.key,
    required this.animation,
    required this.composition,
    this.title = 'Tasbeeh complete',
    this.message = 'Your round of remembrance is complete.',
  });

  final Animation<double> animation;
  final LottieComposition composition;
  final String title;
  final String message;

  static const _green = Color(0xFF07594B);
  static const _deepGreen = Color(0xFF043D34);
  static const _gold = Color(0xFFD6A642);
  static const _softGold = Color(0xFFF4D98A);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final progress = animation.value;
        final entrance = Curves.easeOutCubic.transform(
          (progress / 0.06).clamp(0.0, 1.0),
        );
        final fadeOut = ((1 - progress) / 0.2).clamp(0.0, 1.0);
        final opacity = math.min(entrance, fadeOut).toDouble();
        final scale = 0.92 + (entrance * 0.08);

        return LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(color: _deepGreen.withValues(alpha: opacity * 0.28)),
                IgnorePointer(
                  child: RepaintBoundary(
                    child: Transform.scale(
                      scale: 1.25,
                      child: Lottie(
                        composition: composition,
                        controller: animation,
                        fit: BoxFit.contain,
                        repeat: false,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.translate(
                      offset: Offset(0, (1 - entrance) * 14),
                      child: Transform.scale(
                        scale: scale,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: math
                                .max(
                                  0,
                                  math.min(constraints.maxWidth - 32, 360),
                                )
                                .toDouble(),
                          ),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(1.5),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [_softGold, _gold, _green],
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: _deepGreen.withValues(alpha: 0.32),
                                  blurRadius: 40,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 18),
                                ),
                                BoxShadow(
                                  color: _gold.withValues(alpha: 0.2),
                                  blurRadius: 30,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(
                                24,
                                28,
                                24,
                                24,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [_green, _deepGreen],
                                ),
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _gold.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: _gold.withValues(alpha: 0.42),
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.auto_awesome_rounded,
                                          color: _softGold,
                                          size: 15,
                                        ),
                                        SizedBox(width: 7),
                                        Text(
                                          'GOAL ACHIEVED',
                                          style: TextStyle(
                                            color: _softGold,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.4,
                                            decoration: TextDecoration.none,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 22),
                                  Container(
                                    width: 92,
                                    height: 92,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: _gold.withValues(alpha: 0.12),
                                      border: Border.all(
                                        color: _gold.withValues(alpha: 0.55),
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: _gold.withValues(alpha: 0.18),
                                          blurRadius: 24,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            _softGold.withValues(alpha: 0.26),
                                            _gold.withValues(alpha: 0.08),
                                          ],
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.check_rounded,
                                        color: _softGold,
                                        size: 48,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    title,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 25,
                                      height: 1.15,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.4,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                  const SizedBox(height: 9),
                                  const Text(
                                    'Alhamdulillah',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: _softGold,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.76,
                                      ),
                                      fontSize: 13,
                                      height: 1.45,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 34,
                                        height: 1,
                                        color: _gold.withValues(alpha: 0.5),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        child: Icon(
                                          Icons.auto_awesome_rounded,
                                          color: _gold,
                                          size: 16,
                                        ),
                                      ),
                                      Container(
                                        width: 34,
                                        height: 1,
                                        color: _gold.withValues(alpha: 0.5),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
