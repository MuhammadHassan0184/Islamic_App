import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islam786/features_slices/View/Azkar/Controller/azkar_controller.dart';
import 'package:islam786/features_slices/View/Tasbeeh/Widgets/tasbeeh_celebration.dart';
import 'package:lottie/lottie.dart';

class AzkarCelebrationOverlay extends StatefulWidget {
  const AzkarCelebrationOverlay({super.key, required this.controller});

  final AzkarController controller;

  @override
  State<AzkarCelebrationOverlay> createState() =>
      _AzkarCelebrationOverlayState();
}

class _AzkarCelebrationOverlayState extends State<AzkarCelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Worker _completionWorker;
  LottieComposition? _composition;
  OverlayEntry? _overlayEntry;
  bool _celebrationPending = false;
  String _completedZikrTitle = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _removeCelebration();
        }
      });
    _completionWorker = ever(widget.controller.completedGoalEvent, (_) {
      _completedZikrTitle = widget.controller.completedGoalTitle.value;
      _celebrateGoal();
    });
    unawaited(_loadCelebration());
  }

  Future<void> _loadCelebration() async {
    try {
      final composition = await AssetLottie(
        'assets/animations/Celebrations_Begin.json',
      ).load();
      if (!mounted) return;

      _composition = composition;
      _animationController.duration = composition.duration;
      if (_celebrationPending) {
        _showCelebration();
      }
    } catch (error, stackTrace) {
      debugPrint('Unable to load Azkar celebration animation: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void _celebrateGoal() {
    if (_composition == null) {
      _celebrationPending = true;
      return;
    }

    _showCelebration();
  }

  void _showCelebration() {
    final composition = _composition;
    if (!mounted || composition == null) return;

    _celebrationPending = false;
    _removeCelebration();
    final entry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: IgnorePointer(
          child: TasbeehCelebration(
            animation: _animationController,
            composition: composition,
            title: 'Azkar complete',
            message: _completedZikrTitle.isEmpty
                ? 'Your Azkar goal is complete.'
                : 'Your $_completedZikrTitle goal is complete.',
          ),
        ),
      ),
    );
    _overlayEntry = entry;
    Overlay.of(context, rootOverlay: true).insert(entry);
    _animationController.forward(from: 0);
  }

  void _removeCelebration() {
    final entry = _overlayEntry;
    _overlayEntry = null;
    if (entry != null) {
      entry.remove();
      entry.dispose();
    }
  }

  @override
  void dispose() {
    _removeCelebration();
    _completionWorker.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
