import 'package:material_ui/material_ui.dart';

/// Large outlined pokéball used as a faint decorative background.
class PokeballWatermark extends StatelessWidget {
  const new({required this.size, required this.color, super.key});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _PokeballPainter(color),
      ),
    );
  }
}

class _PokeballPainter extends CustomPainter {
  const new(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final stroke = radius * 0.14;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    canvas
      ..drawCircle(center, radius - stroke / 2, paint)
      ..drawLine(
        Offset(stroke, center.dy),
        Offset(size.width - stroke, center.dy),
        paint,
      )
      ..drawCircle(center, radius * 0.28, paint);
  }

  @override
  bool shouldRepaint(_PokeballPainter old) => old.color != color;
}
