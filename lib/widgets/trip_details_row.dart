import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

class TripDetailsRow extends StatefulWidget {
  const TripDetailsRow({
    super.key,
    required this.title,
    this.value,
    // Step 2
  });

  final String title;
  final String? value;

  @override
  State<TripDetailsRow> createState() => _TripDetailsRowState();
}

class _TripDetailsRowState extends State<TripDetailsRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120.w,
          child: Text(
            '${widget.title} :',
            style: const TextStyle(
              color: Color(0xFF908F8F),
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1,
            ),
          ),
        ),
        SizedBox(
          // width: 100.w,
          child: Text(
            widget.value ?? '',
            style: const TextStyle(
              color: Color(0xFF1E1E1E),
              fontSize: 15,
              fontWeight: FontWeight.w400,
              height: 0,
            ),
          ),
        ),
      ],
    );
  }
}
