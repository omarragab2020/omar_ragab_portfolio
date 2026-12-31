import 'package:flutter/material.dart';

/// A widget that counts up from 0 to a target number with animation.
/// Supports plain numbers, numbers with "+" suffix, and "K+" notation.
class AnimatedCounter extends StatefulWidget {
  final int targetValue;
  final String suffix; // e.g. "+", "K+", ""
  final Duration duration;
  final TextStyle style;

  const AnimatedCounter({
    super.key,
    required this.targetValue,
    this.suffix = "",
    this.duration = const Duration(milliseconds: 1500),
    required this.style,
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
      curve: const Interval(0.0, 1.0, curve: Curves.easeOutCubic),
    ));
    
    // Ensure animation restarts if widget is rebuilt in a list
    _controller.reset();
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetValue != widget.targetValue) {
      _animation = Tween<double>(begin: 0, end: widget.targetValue.toDouble())
          .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
      _controller.reset();
      _controller.forward();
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
