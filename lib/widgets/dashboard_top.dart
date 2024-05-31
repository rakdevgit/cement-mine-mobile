import 'package:flutter/material.dart';

import '../const/constant.dart';

class DashboardTopWidget extends StatelessWidget {
  const DashboardTopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello,',
              style: TextStyle(
                color: Color(0xFFA4A4A4),
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Paul Kane',
              style: TextStyle(
                color: Color(0xFF303030),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            )
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.sync),
              onPressed: () {},
              color: primaryColor,
            ),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Last sync',
                  style: TextStyle(
                    color: Color(0xFFA4A4A4),
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  '01:12PM',
                  style: TextStyle(
                    color: Color(0xFF565555),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}
