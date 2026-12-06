import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/menu_item.dart';

class AvatarIllustration extends StatelessWidget {
  const AvatarIllustration({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFBFE4F2),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140A6A81),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ClipOval(child: CustomPaint(painter: _AvatarPainter())),
    );
  }
}

class _AvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Shirt / shoulders
    final shirtPaint = Paint()..color = const Color(0xFF1D6E8C);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.96),
        width: w * 0.78,
        height: h * 0.52,
      ),
      shirtPaint,
    );

    // Collar
    final collarPaint = Paint()..color = Colors.white;
    final collarPath = Path()
      ..moveTo(w * 0.37, h * 0.74)
      ..lineTo(w * 0.5, h * 0.86)
      ..lineTo(w * 0.63, h * 0.74)
      ..close();
    canvas.drawPath(collarPath, collarPaint);

    // Neck
    final skinPaint = Paint()..color = const Color(0xFFF6C6A5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.68),
          width: w * 0.18,
          height: h * 0.18,
        ),
        const Radius.circular(4),
      ),
      skinPaint,
    );

    // Ears
    canvas.drawCircle(Offset(w * 0.30, h * 0.45), w * 0.06, skinPaint);
    canvas.drawCircle(Offset(w * 0.70, h * 0.45), w * 0.06, skinPaint);

    // Hair back
    final hairPaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.23, hairPaint);

    // Head / face
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.45),
        width: w * 0.38,
        height: h * 0.42,
      ),
      skinPaint,
    );

    // Front hair fringe
    final hairPath = Path()
      ..moveTo(w * 0.30, h * 0.40)
      ..quadraticBezierTo(w * 0.33, h * 0.20, w * 0.52, h * 0.20)
      ..quadraticBezierTo(w * 0.70, h * 0.20, w * 0.70, h * 0.39)
      ..quadraticBezierTo(w * 0.57, h * 0.30, w * 0.44, h * 0.34)
      ..quadraticBezierTo(w * 0.35, h * 0.36, w * 0.30, h * 0.40)
      ..close();
    canvas.drawPath(hairPath, hairPaint);

    // Eyes
    final eyePaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawCircle(Offset(w * 0.43, h * 0.46), w * 0.024, eyePaint);
    canvas.drawCircle(Offset(w * 0.57, h * 0.46), w * 0.024, eyePaint);

    // Smile
    final smilePaint = Paint()
      ..color = const Color(0xFF9F5D46)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final smilePath = Path()
      ..moveTo(w * 0.44, h * 0.54)
      ..quadraticBezierTo(w * 0.50, h * 0.59, w * 0.56, h * 0.54);
    canvas.drawPath(smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class WarungStallIllustration extends StatelessWidget {
  const WarungStallIllustration({
    super.key,
    this.width = 128,
    this.height = 108,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: _WarungStallPainter()),
    );
  }
}

class _WarungStallPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ground shadow
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.87, w * 0.84, h * 0.08),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0x33053C4A),
    );

    // Main stall body
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.40, w * 0.72, h * 0.48),
      const Radius.circular(6),
    );
    canvas.drawRRect(bodyRect, Paint()..color = const Color(0xFFFDF8EE));

    // Serving window opening
    final windowRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.21, h * 0.47, w * 0.42, h * 0.23),
      const Radius.circular(4),
    );
    canvas.drawRRect(windowRect, Paint()..color = const Color(0xFF0E5A6D));

    // Food jars/bowls inside window
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.25, h * 0.56, w * 0.09, h * 0.12),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFFF5B400),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.37, h * 0.58, w * 0.10, h * 0.10),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFF69C6D6),
    );
    canvas.drawCircle(
      Offset(w * 0.54, h * 0.63),
      w * 0.045,
      Paint()..color = const Color(0xFFEF6C57),
    );

    // Side menu board on stall
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.68, h * 0.49, w * 0.13, h * 0.20),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFDCEEF2),
    );

    // Wooden counter ledge
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.10, h * 0.69, w * 0.80, h * 0.065),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFD99B52),
    );

    // Lower front panel stripes
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.16, h * 0.76, w * 0.68, h * 0.11),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF288FA5),
    );

    // Awning base trapezoid
    final awningPath = Path()
      ..moveTo(w * 0.14, h * 0.17)
      ..lineTo(w * 0.86, h * 0.17)
      ..lineTo(w * 0.94, h * 0.38)
      ..lineTo(w * 0.06, h * 0.38)
      ..close();
    canvas.drawPath(awningPath, Paint()..color = const Color(0xFFFAF4E8));

    // Awning stripes (6 columns alternating)
    const stripeCount = 6;
    final topStart = w * 0.14;
    final topEnd = w * 0.86;
    final botStart = w * 0.06;
    final botEnd = w * 0.94;
    final topStep = (topEnd - topStart) / stripeCount;
    final botStep = (botEnd - botStart) / stripeCount;

    for (var i = 0; i < stripeCount; i++) {
      final isTeal = i.isEven;
      final stripeColor = isTeal
          ? const Color(0xFF39A3B8)
          : const Color(0xFFFAF4E8);
      final tLeft = topStart + topStep * i;
      final tRight = tLeft + topStep;
      final bLeft = botStart + botStep * i;
      final bRight = bLeft + botStep;

      final stripe = Path()
        ..moveTo(tLeft, h * 0.17)
        ..lineTo(tRight, h * 0.17)
        ..lineTo(bRight, h * 0.38)
        ..lineTo(bLeft, h * 0.38)
        ..close();
      canvas.drawPath(stripe, Paint()..color = stripeColor);

      // Scalloped bottom tab
      final scallopColor = isTeal
          ? const Color(0xFF2D8B9E)
          : const Color(0xFFEBE2D0);
      canvas.drawArc(
        Rect.fromLTWH(bLeft, h * 0.335, botStep, h * 0.09),
        0,
        math.pi,
        true,
        Paint()..color = scallopColor,
      );
    }

    // Top roof trim bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.13, h * 0.14, w * 0.74, h * 0.045),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFFDF8EE),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MenuFoodIllustration extends StatelessWidget {
  const MenuFoodIllustration({super.key, required this.type, this.size = 62});

  final MenuIllustrationType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F5F7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: CustomPaint(painter: _MenuFoodPainter(type: type)),
      ),
    );
  }
}

class _MenuFoodPainter extends CustomPainter {
  _MenuFoodPainter({required this.type});

  final MenuIllustrationType type;

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case MenuIllustrationType.baksoUrat:
        _paintBakso(canvas, size);
        break;
      case MenuIllustrationType.sotoBetawi:
        _paintSoto(canvas, size);
        break;
      case MenuIllustrationType.esKelapaMuda:
        _paintKelapa(canvas, size);
        break;
    }
  }

  void _paintBakso(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Bowl shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.78),
        width: w * 0.64,
        height: h * 0.14,
      ),
      Paint()..color = const Color(0x1A000000),
    );

    // Bowl exterior
    final bowlPath = Path()
      ..moveTo(w * 0.14, h * 0.45)
      ..quadraticBezierTo(w * 0.17, h * 0.78, w * 0.50, h * 0.78)
      ..quadraticBezierTo(w * 0.83, h * 0.78, w * 0.86, h * 0.45)
      ..close();
    canvas.drawPath(bowlPath, Paint()..color = Colors.white);
    canvas.drawPath(
      bowlPath,
      Paint()
        ..color = const Color(0xFFCBD5E1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    // Bowl rim & broth
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.45),
        width: w * 0.72,
        height: h * 0.28,
      ),
      Paint()..color = Colors.white,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.45),
        width: w * 0.64,
        height: h * 0.22,
      ),
      Paint()..color = const Color(0xFFD69A54),
    );

    // Yellow noodles
    final noodlePaint = Paint()
      ..color = const Color(0xFFF6C958)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.44, h * 0.48),
        width: w * 0.28,
        height: h * 0.10,
      ),
      0.2,
      2.6,
      false,
      noodlePaint,
    );

    // Meatballs (bakso)
    final meatPaint = Paint()..color = const Color(0xFF7D5438);
    final meatHighlight = Paint()..color = const Color(0xFF9C6D4C);
    final meatballs = [
      Offset(w * 0.37, h * 0.43),
      Offset(w * 0.53, h * 0.40),
      Offset(w * 0.63, h * 0.46),
      Offset(w * 0.48, h * 0.48),
    ];
    for (final center in meatballs) {
      canvas.drawCircle(center, w * 0.085, meatPaint);
      canvas.drawCircle(
        Offset(center.dx - w * 0.025, center.dy - h * 0.025),
        w * 0.024,
        meatHighlight,
      );
    }

    // Green scallions & chili accent
    final greenPaint = Paint()..color = const Color(0xFF2E9E5B);
    canvas.drawCircle(Offset(w * 0.33, h * 0.47), w * 0.024, greenPaint);
    canvas.drawCircle(Offset(w * 0.57, h * 0.48), w * 0.024, greenPaint);
    canvas.drawCircle(Offset(w * 0.45, h * 0.39), w * 0.022, greenPaint);
    canvas.drawCircle(
      Offset(w * 0.55, h * 0.45),
      w * 0.018,
      Paint()..color = const Color(0xFFE53935),
    );

    // Chopsticks resting on rim
    final stickPaint = Paint()
      ..color = const Color(0xFF5D4037)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.58, h * 0.33),
      Offset(w * 0.88, h * 0.22),
      stickPaint,
    );
    canvas.drawLine(
      Offset(w * 0.61, h * 0.36),
      Offset(w * 0.90, h * 0.27),
      stickPaint,
    );
  }

  void _paintSoto(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Bowl shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.78),
        width: w * 0.64,
        height: h * 0.14,
      ),
      Paint()..color = const Color(0x1A000000),
    );

    // Bowl exterior
    final bowlPath = Path()
      ..moveTo(w * 0.14, h * 0.45)
      ..quadraticBezierTo(w * 0.17, h * 0.78, w * 0.50, h * 0.78)
      ..quadraticBezierTo(w * 0.83, h * 0.78, w * 0.86, h * 0.45)
      ..close();
    canvas.drawPath(bowlPath, Paint()..color = Colors.white);
    canvas.drawPath(
      bowlPath,
      Paint()
        ..color = const Color(0xFF0A6A81)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Rim and rich golden soto broth
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.45),
        width: w * 0.72,
        height: h * 0.28,
      ),
      Paint()..color = Colors.white,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.45),
        width: w * 0.64,
        height: h * 0.22,
      ),
      Paint()..color = const Color(0xFFF3B33D),
    );

    // Emping crackers
    final crackerPaint = Paint()..color = const Color(0xFFFDF0B6);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.36, h * 0.42),
        width: w * 0.15,
        height: h * 0.09,
      ),
      crackerPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.64, h * 0.43),
        width: w * 0.14,
        height: h * 0.08,
      ),
      crackerPaint,
    );

    // Beef cubes
    final beefPaint = Paint()..color = const Color(0xFF8B4A2B);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.48, h * 0.46),
          width: w * 0.11,
          height: h * 0.08,
        ),
        const Radius.circular(3),
      ),
      beefPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.57, h * 0.49),
          width: w * 0.09,
          height: h * 0.07,
        ),
        const Radius.circular(3),
      ),
      beefPaint,
    );

    // Tomato slice & green onions
    canvas.drawCircle(
      Offset(w * 0.39, h * 0.49),
      w * 0.048,
      Paint()..color = const Color(0xFFE5483F),
    );
    final herbPaint = Paint()..color = const Color(0xFF2E9E5B);
    canvas.drawCircle(Offset(w * 0.50, h * 0.40), w * 0.022, herbPaint);
    canvas.drawCircle(Offset(w * 0.60, h * 0.46), w * 0.02, herbPaint);
  }

  void _paintKelapa(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.83),
        width: w * 0.50,
        height: h * 0.10,
      ),
      Paint()..color = const Color(0x1A000000),
    );

    // Coconut green body
    final bodyRect = Rect.fromCenter(
      center: Offset(w * 0.50, h * 0.56),
      width: w * 0.56,
      height: h * 0.52,
    );
    canvas.drawOval(bodyRect, Paint()..color = const Color(0xFF43A047));

    // Shading arc on right side
    canvas.drawArc(
      bodyRect,
      -0.3,
      2.1,
      false,
      Paint()
        ..color = const Color(0xFF2E7D32)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.06,
    );

    // Sliced open top (white coconut meat)
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.37),
        width: w * 0.44,
        height: h * 0.19,
      ),
      Paint()..color = Colors.white,
    );

    // Coconut water & ice inside
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.37),
        width: w * 0.34,
        height: h * 0.13,
      ),
      Paint()..color = const Color(0xFFBDEAF2),
    );

    // Ice cubes
    final icePaint = Paint()..color = const Color(0xFFEFFBFD);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.38, h * 0.34, w * 0.09, h * 0.07),
        const Radius.circular(2),
      ),
      icePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.50, h * 0.33, w * 0.09, h * 0.07),
        const Radius.circular(2),
      ),
      icePaint,
    );

    // Striped straw sticking out
    final strawPaint = Paint()
      ..color = const Color(0xFF0A6A81)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final strawPath = Path()
      ..moveTo(w * 0.53, h * 0.37)
      ..lineTo(w * 0.65, h * 0.17)
      ..lineTo(w * 0.77, h * 0.15);
    canvas.drawPath(strawPath, strawPaint);
  }

  @override
  bool shouldRepaint(covariant _MenuFoodPainter oldDelegate) =>
      oldDelegate.type != type;
}

class EmptyBasketIllustration extends StatelessWidget {
  const EmptyBasketIllustration({super.key, this.size = 132});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.86,
      child: CustomPaint(painter: _EmptyBasketPainter()),
    );
  }
}

class _EmptyBasketPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final lightCyan = Paint()..color = const Color(0xFFD6F1F5);
    final bodyCyan = Paint()..color = const Color(0xFFB3E0E8);

    // Handle arch
    final handlePaint = Paint()
      ..color = const Color(0xFFD6F1F5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round;
    final handlePath = Path()
      ..moveTo(w * 0.25, h * 0.40)
      ..cubicTo(w * 0.25, h * 0.05, w * 0.75, h * 0.05, w * 0.75, h * 0.40);
    canvas.drawPath(handlePath, handlePaint);

    // Basket body
    final bodyPath = Path()
      ..moveTo(w * 0.12, h * 0.45)
      ..lineTo(w * 0.88, h * 0.45)
      ..lineTo(w * 0.79, h * 0.88)
      ..quadraticBezierTo(w * 0.77, h * 0.94, w * 0.70, h * 0.94)
      ..lineTo(w * 0.30, h * 0.94)
      ..quadraticBezierTo(w * 0.23, h * 0.94, w * 0.21, h * 0.88)
      ..close();
    canvas.drawPath(bodyPath, bodyCyan);

    // Top rim bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.07, h * 0.37, w * 0.86, h * 0.11),
        Radius.circular(w * 0.055),
      ),
      lightCyan,
    );

    // Handle hinge dots
    final dotPaint = Paint()..color = const Color(0xFF0A6A81);
    canvas.drawCircle(Offset(w * 0.25, h * 0.425), w * 0.024, dotPaint);
    canvas.drawCircle(Offset(w * 0.75, h * 0.425), w * 0.024, dotPaint);

    // Vertical cutout slats
    final slotPaint = Paint()..color = const Color(0xFF0A697F);
    const slotCount = 4;
    final totalSlotsWidth = w * 0.48;
    final startX = (w - totalSlotsWidth) / 2;
    final step = totalSlotsWidth / (slotCount - 1);
    for (var i = 0; i < slotCount; i++) {
      final cx = startX + step * i;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(cx, h * 0.70),
            width: w * 0.055,
            height: h * 0.28,
          ),
          Radius.circular(w * 0.028),
        ),
        slotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PaymentSuccessIllustration extends StatelessWidget {
  const PaymentSuccessIllustration({super.key, this.size = 165});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _PaymentSuccessPainter()),
    );
  }
}

class _PaymentSuccessPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft backdrop glow
    canvas.drawCircle(
      Offset(w * 0.48, h * 0.52),
      w * 0.38,
      Paint()..color = const Color(0x26FFFFFF),
    );

    // Tilted paper receipt
    canvas.save();
    canvas.translate(w * 0.44, h * 0.50);
    canvas.rotate(-0.16);

    final rw = w * 0.50;
    final rh = h * 0.68;
    final left = -rw / 2;
    final top = -rh / 2;
    final right = rw / 2;
    final bottom = rh / 2;

    // Receipt shadow
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left + 4, top + 6, rw, rh),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0x1F0A6A81),
    );

    // Receipt path with perforated zigzag top and bottom
    const teeth = 5;
    final step = rw / teeth;
    final toothH = h * 0.032;

    final receiptPath = Path()..moveTo(left, top + toothH);
    for (var i = 0; i < teeth; i++) {
      receiptPath.lineTo(left + step * (i + 0.5), top);
      receiptPath.lineTo(left + step * (i + 1), top + toothH);
    }
    receiptPath.lineTo(right, bottom - toothH);
    for (var i = teeth; i > 0; i--) {
      receiptPath.lineTo(left + step * (i - 0.5), bottom);
      receiptPath.lineTo(left + step * (i - 1), bottom - toothH);
    }
    receiptPath.close();

    canvas.drawPath(receiptPath, Paint()..color = const Color(0xFFF6FBFC));
    canvas.drawPath(
      receiptPath,
      Paint()
        ..color = const Color(0xFFD3E6EB)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Placeholder receipt text bars
    final linePaint = Paint()..color = const Color(0xFFCAE0E6);
    final lineWidths = [0.64, 0.48, 0.68, 0.56, 0.40];
    for (var i = 0; i < lineWidths.length; i++) {
      final y = top + rh * (0.24 + i * 0.125);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left + rw * 0.16, y, rw * lineWidths[i], 5.5),
          const Radius.circular(3),
        ),
        linePaint,
      );
    }
    canvas.restore();

    // Checkmark circle badge at bottom-right
    final badgeCenter = Offset(w * 0.69, h * 0.66);
    final badgeRadius = w * 0.175;

    // Halo ring
    canvas.drawCircle(
      badgeCenter,
      badgeRadius * 1.22,
      Paint()..color = const Color(0x33138A9E),
    );

    // Solid teal badge
    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()..color = const Color(0xFF0E7D93),
    );

    // Crisp white checkmark
    final checkPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.042
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final checkPath = Path()
      ..moveTo(
        badgeCenter.dx - badgeRadius * 0.40,
        badgeCenter.dy + badgeRadius * 0.04,
      )
      ..lineTo(
        badgeCenter.dx - badgeRadius * 0.08,
        badgeCenter.dy + badgeRadius * 0.36,
      )
      ..lineTo(
        badgeCenter.dx + badgeRadius * 0.45,
        badgeCenter.dy - badgeRadius * 0.30,
      );

    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
