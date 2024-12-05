import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

import '../const/resizing.dart';

class LinearProgressWidget extends StatelessWidget {
  const LinearProgressWidget(
      {super.key,
      required this.text,
      required this.color,
      required this.value,
      required this.progress});

  final Color color;
  final String text;
  final int value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF909090),
            fontSize: 12,
            fontWeight: FontWeight.w500,
            fontFamily: 'Lato',
            height: 0,
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              // margin: const EdgeInsets.only(left: 25),
              child: Text(
                '${value}T',
                style: TextStyle(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Lato',
                  height: 0,
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 145.0.w(),
              child: LinearProgressIndicator(
                backgroundColor: const Color(0xFFECECEC),
                borderRadius: BorderRadius.circular(10),
                minHeight: 10,
                value: progress,
                semanticsValue: "Sagar",
                semanticsLabel: "100",
                color: color,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
