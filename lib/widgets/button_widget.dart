import 'package:flutter/material.dart';
import 'package:oremetrics/const/constant.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget(
      {super.key, this.onPressed, required this.text, this.color});

  final void Function()? onPressed;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? primaryColor,
        foregroundColor: const Color(0xFF303030),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: color != null ? Colors.white : const Color(0xFF303030),
          fontSize: 18,
          fontWeight: FontWeight.w600,
          height: 0,
        ),
      ),
    );
  }
}
