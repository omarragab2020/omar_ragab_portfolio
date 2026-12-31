import 'package:flutter/material.dart';

/// A widget that counts up from 0 to [targetValue] using a single
/// [AnimationController] with [Curves.easeOutCubic].
///
/// - Animates only the number; [suffix] stays static.
/// - Respects [MediaQuery.disableAnimations].
/// - Runs once per visit when [play] becomes true and never resets.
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
    this.duration = const Duration(milliseconds: 1800),
    required this.style,
    this.play = false,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = _buildAnimation();
  }

  Animation<double> _buildAnimation() {
    return Tween<double>(begin: 0, end: widget.targetValue.toDouble()).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeStart();
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (oldWidget.targetValue != widget.targetValue) {
      _animation = _buildAnimation();
    }
    _maybeStart();
  }

  void _maybeStart() {
    final disableAnimations = MediaQuery.of(context).disableAnimations;
    if (disableAnimations) {
      _hasStarted = true;
      _controller.value = 1.0;
      return;
    }
    if (widget.play && !_hasStarted) {
      _hasStarted = true;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.of(context).disableAnimations;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (disableAnimations)
          Text(
            "${widget.targetValue}",
            style: widget.style,
          )
        else
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Text(
                "${_animation.value.round()}",
                style: widget.style,
              );
            },
          ),
        if (widget.suffix.isNotEmpty)
          Text(
            widget.suffix,
            style: widget.style,
          ),
      ],
    );
  }
}
