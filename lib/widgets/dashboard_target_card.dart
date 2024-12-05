import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

import 'box_icon.dart';
import 'custom_card.dart';
import 'liner_progess.dart';

class DashboardTargetCard extends StatelessWidget {
  const DashboardTargetCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: EdgeInsets.all(5),
                child: const BoxIconWidget(
                    color: Color(0xFFE0FFF7),
                    iconPath: 'assets/icons/mining.svg'),
              ),
              SizedBox(
                width: 141.w,
                child: const Text(
                  'TARGET',
                  style: TextStyle(
                    color: Color(0x19303030),
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    height: 0,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 6),
          const LinearProgressWidget(
              text: 'Total Target',
              color: Color(0xFF00D09C),
              value: 50,
              progress: 1),
          const SizedBox(height: 20),
          const LinearProgressWidget(
              text: 'Completed',
              color: Color(0xFF0091E7),
              value: 33,
              progress: 33 / 50),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
