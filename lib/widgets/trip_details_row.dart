import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

class TripDetailsRow extends StatelessWidget {
  const TripDetailsRow({super.key, required this.title, required this.value});
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120.w,
          child: Text(
            '$title :',
            style: const TextStyle(
              color: Color(0xFF908F8F),
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 0,
            ),
          ),
        ),
        SizedBox(
          width: 150.w,
          child: Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1E1E1E),
              fontSize: 16,
              fontWeight: FontWeight.w400,
              height: 0,
            ),
          ),
        ),
      ],
    );
  }
}
