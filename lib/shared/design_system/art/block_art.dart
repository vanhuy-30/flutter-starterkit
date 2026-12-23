import 'dart:math';

import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Illustrations built from simple blocks on a grid.
///
/// They are drawn in the colors of the theme, so they follow your brand and
/// dark mode without any image to replace.
///
/// Each string is a row and each word a block: a shape and a color.
///
/// - Shapes: `s` square, `o` circle, `r` ring, and quarter circles whose
///   corner points to the top left `a`, top right `b`, bottom right `c` or
///   bottom left `d`.
/// - Colors: `p` primary, `l` light primary, `y` accent, `i` text color.
/// - `..` leaves the place empty.
class BlockArts {
  BlockArts._();

  static const logo = ['cp oy', 'sp ap'];

  static const plan = [
    'cp sp sp sp dp',
    'ol ol oy ol ol',
    'ol op op ol ol',
    'ol ol ol ol oi',
  ];

  static const focus = [
    'cl sl .. oy ..',
    'sl cp sp dp ..',
    '.. sp oy sp dl',
    'oi bp sp ap sl',
    '.. .. bl sl al',
  ];

  static const progress = [
    '.. .. .. cp dp',
    '.. oy .. sp sp',
    'cl dl cp sp sp',
    'sl sl sp ry sp',
    'sl oi sp sp ap',
  ];

  static const empty = ['cl sl dl', 'sl oy sl', 'bl sl ap'];
  static const search = [
    'cp sp dp ..',
    'sp sl sp ..',
    'bp sp ap ..',
    '.. .. .. oy',
  ];
  static const mail = ['cl sl dl', 'sp oy sp', 'bp sp ap'];
  static const notFound = ['cp sp dl', 'sp .. sl', 'bp oy al'];
}

class BlockArt extends StatefulWidget {
  final List<String> rows;
  final double width;

  /// Lets the blocks appear one after another.
  final bool animate;

  const BlockArt(
    this.rows, {
    super.key,
    required this.width,
    this.animate = true,
  });

  @override
  State<BlockArt> createState() => _BlockArtState();
}

class _BlockArtState extends State<BlockArt>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: AppMotion.slow,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (widget.animate && !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward();
    } else {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final grid = [for (final row in widget.rows) row.split(' ')];

    return ExcludeSemantics(
      child: CustomPaint(
        size: Size(
          widget.width,
          widget.width / grid.first.length * grid.length,
        ),
        painter: _BlockPainter(
          grid: grid,
          animation: _controller,
          colors: {
            'p': colors.primary,
            'l': colors.primaryContainer,
            'y': colors.tertiary,
            'i': colors.onSurface,
          },
        ),
      ),
    );
  }
}

class _BlockPainter extends CustomPainter {
  final List<List<String>> grid;
  final Animation<double> animation;
  final Map<String, Color> colors;

  _BlockPainter({
    required this.grid,
    required this.animation,
    required this.colors,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / grid.first.length;
    final last = grid.length + grid.first.length - 2;

    for (var row = 0; row < grid.length; row++) {
      for (var column = 0; column < grid[row].length; column++) {
        final block = grid[row][column];
        if (block == '..') continue;

        // The blocks land in diagonal order.
        final start = last == 0 ? 0.0 : (row + column) / last * 0.6;
        final scale = Interval(
          start,
          start + 0.4,
          curve: Curves.easeOutBack,
        ).transform(animation.value);
        if (scale <= 0) continue;

        canvas
          ..save()
          ..translate((column + 0.5) * cell, (row + 0.5) * cell)
          ..scale(scale);
        _paintBlock(canvas, block, cell);
        canvas.restore();
      }
    }
  }

  void _paintBlock(Canvas canvas, String block, double cell) {
    final paint = Paint()..color = colors[block[1]]!;
    // Slightly larger than the cell, which hides the seams between blocks.
    final half = cell / 2 + 0.25;
    final square = Rect.fromCircle(center: Offset.zero, radius: half);

    void quarter(Offset corner, double startAngle) => canvas.drawArc(
      Rect.fromCircle(center: corner, radius: half * 2),
      startAngle,
      pi / 2,
      true,
      paint,
    );

    switch (block[0]) {
      case 's':
        canvas.drawRect(square, paint);
      case 'o':
        canvas.drawCircle(Offset.zero, cell / 2, paint);
      case 'r':
        canvas.drawCircle(
          Offset.zero,
          cell * 0.34,
          paint
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.32,
        );
      case 'a':
        quarter(square.topLeft, 0);
      case 'b':
        quarter(square.topRight, pi / 2);
      case 'c':
        quarter(square.bottomRight, pi);
      case 'd':
        quarter(square.bottomLeft, -pi / 2);
    }
  }

  @override
  bool shouldRepaint(_BlockPainter oldDelegate) =>
      oldDelegate.grid != grid || oldDelegate.colors != colors;
}

/// The mark of the app. Replace it with your own logo.
class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) =>
      BlockArt(BlockArts.logo, width: size, animate: false);
}
