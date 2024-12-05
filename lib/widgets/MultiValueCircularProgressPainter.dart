// import 'dart:math' as math;
// import 'package:flutter/material.dart';

// class MultiValueCircularProgressPainter extends CustomPainter {
//   final double value1;
//   final double value2;
//   final double value3;

//   MultiValueCircularProgressPainter({
//     required this.value1,
//     required this.value2,
//     required this.value3,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint1 = Paint()
//       ..color = Colors.red
//       ..strokeWidth = 11
//       ..style = PaintingStyle.stroke;

//     final paint2 = Paint()
//       ..color = Colors.blue
//       ..strokeWidth = 8
//       ..style = PaintingStyle.stroke;

//     final paint3 = Paint()
//       ..color = Colors.green
//       ..strokeWidth = 5
//       ..style = PaintingStyle.stroke;

//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = size.width / 2;

//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       -math.pi / 2,
//       2 * math.pi * value1,
//       false,
//       paint1,
//     );

//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius - 8),
//       -math.pi / 2,
//       2 * math.pi * value2,
//       false,
//       paint2,
//     );

//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius - 16),
//       -math.pi / 2,
//       2 * math.pi * value3,
//       false,
//       paint3,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return true;
//   }
// }
