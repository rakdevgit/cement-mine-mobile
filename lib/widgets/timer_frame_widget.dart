import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

class TimerFrame extends StatelessWidget {
  const TimerFrame({super.key, this.text = '00:00:00'});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 244,
      height: 244,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        border: GradientBoxBorder(
          gradient: LinearGradient(colors: [
            Color.fromARGB(255, 43, 166, 255),
            Color.fromARGB(255, 0, 218, 212),
            Color.fromARGB(255, 172, 250, 112)
          ]),
          width: 8,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.all(15),
        decoration: const ShapeDecoration(
          color: Colors.white,
          shape: CircleBorder(),
          shadows: [
            BoxShadow(
              color: Color(0x3F000000),
              blurRadius: 6,
              offset: Offset(0, 3),
              spreadRadius: 0,
            )
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style:  const TextStyle(
            color: Color(0xFF303030),
            fontSize: 38,
            fontWeight: FontWeight.w700,
            height: 0,
            letterSpacing: 3.80,
          ),
        ),
      ),
    );
  }
}
