import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Fades and slides its child in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Offset from;
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.from = const Offset(0, 0.12),
  });

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );
  late final _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  final _key = UniqueKey();
  Timer? _timer;
  bool _started = false;

  void _onVisibility(VisibilityInfo info) {
    if (_started || info.visibleFraction < 0.1) return;
    _started = true;
    _timer = Timer(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: _onVisibility,
      child: FadeTransition(
        opacity: _curve,
        child: SlideTransition(
          position: Tween(begin: widget.from, end: Offset.zero).animate(_curve),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Gently bobs its child up and down forever.
class Floating extends StatefulWidget {
  final Widget child;
  final double distance;
  final Duration period;
  const Floating({
    super.key,
    required this.child,
    this.distance = 12,
    this.period = const Duration(seconds: 4),
  });

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) => Transform.translate(
        offset: Offset(
          0,
          math.sin(_controller.value * 2 * math.pi) * widget.distance,
        ),
        child: child,
      ),
    );
  }
}

/// Types out each word, pauses, deletes it, and moves to the next.
class Typewriter extends StatefulWidget {
  final List<String> words;
  final TextStyle? style;
  final Color cursorColor;
  const Typewriter({
    super.key,
    required this.words,
    this.style,
    required this.cursorColor,
  });

  @override
  State<Typewriter> createState() => _TypewriterState();
}

class _TypewriterState extends State<Typewriter> {
  Timer? _timer;
  int _word = 0;
  int _chars = 0;
  bool _deleting = false;
  int _pause = 0;
  int _tick = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 70), (_) => _step());
  }

  void _step() {
    final current = widget.words[_word];
    setState(() {
      _tick++;
      if (_pause > 0) {
        _pause--;
      } else if (!_deleting) {
        if (_chars < current.length) {
          _chars++;
        } else {
          _deleting = true;
          _pause = 25;
        }
      } else if (_chars > 0) {
        _chars--;
      } else {
        _deleting = false;
        _word = (_word + 1) % widget.words.length;
        _pause = 5;
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.words[_word].substring(0, _chars);
    final cursorOn = (_tick ~/ 7).isEven;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: text),
          TextSpan(
            text: '|',
            style: TextStyle(
              color: cursorOn ? widget.cursorColor : Colors.transparent,
            ),
          ),
        ],
      ),
      style: widget.style,
    );
  }
}

/// Soft, slowly drifting colour blobs painted behind content.
class AnimatedBlobs extends StatefulWidget {
  final List<Color> colors;
  const AnimatedBlobs({super.key, required this.colors});

  @override
  State<AnimatedBlobs> createState() => _AnimatedBlobsState();
}

class _AnimatedBlobsState extends State<AnimatedBlobs>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(painter: _BlobPainter(_controller, widget.colors)),
    );
  }
}

class _BlobPainter extends CustomPainter {
  final Animation<double> t;
  final List<Color> colors;
  _BlobPainter(this.t, this.colors) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final a = t.value * 2 * math.pi;
    final blobs = [
      (
        Offset(
          size.width * (0.15 + 0.08 * math.sin(a)),
          size.height * (0.3 + 0.1 * math.cos(a)),
        ),
        0.45,
      ),
      (
        Offset(
          size.width * (0.85 + 0.06 * math.cos(a)),
          size.height * (0.25 + 0.12 * math.sin(a)),
        ),
        0.4,
      ),
      (
        Offset(
          size.width * (0.6 + 0.1 * math.sin(a + 2)),
          size.height * (0.85 + 0.08 * math.cos(a + 1)),
        ),
        0.35,
      ),
    ];
    for (final (i, (center, scale)) in blobs.indexed) {
      final radius = size.shortestSide * scale;
      final color = colors[i % colors.length];
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [color.withValues(alpha: 0.18), color.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: center, radius: radius)),
      );
    }
  }

  @override
  bool shouldRepaint(_BlobPainter old) => false;
}

/// Slightly enlarges its child on mouse hover.
class HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;
  const HoverScale({super.key, required this.child, this.scale = 1.08});

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover ? widget.scale : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
