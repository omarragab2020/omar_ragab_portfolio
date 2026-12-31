import 'package:flutter/material.dart';

/// A widget that counts up from 0 to a target number with animation.
/// Supports triggering on scroll visibility via [play].
class AnimatedCounter extends StatefulWidget {
  final int targetValue;
  final String suffix; // e.g. "+", "K+", ""
  final Duration duration;
  final TextStyle style;
  final bool play;

  const AnimatedCounter({
    super.key,
    required this.targetValue,
    this.suffix = "",
    this.duration = const Duration(milliseconds: 1200),
    required this.style,
    this.play = true,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = Tween<double>(begin: 0, end: widget.targetValue.toDouble())
        .animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    if (widget.play) {
      _controller.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetValue != widget.targetValue) {
      _animation = Tween<double>(begin: 0, end: widget.targetValue.toDouble())
          .animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ));
    }
    if (widget.play && !oldWidget.play) {
      _controller.forward(from: 0);
    } else if (!widget.play && oldWidget.play) {
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final currentValue = _animation.value.round();
        return Text(
          "$currentValue${widget.suffix}",
          style: widget.style,
        );
      },
    );
  }
}
