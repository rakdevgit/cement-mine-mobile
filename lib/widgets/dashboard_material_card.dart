import 'package:flutter/cupertino.dart';
import 'box_icon.dart';
import 'custom_card.dart';

class DashboardMaterialCardWidget extends StatelessWidget {
  const DashboardMaterialCardWidget({
    super.key,
    required this.title,
    required this.iconPath,
    required this.value,
    required this.boxColor,
    required this.textColor,
  });

  final String title;
  final String iconPath;
  final int value;
  final Color boxColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CustomCardWidget(
        height: 90,
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.all(5),
              child: Column(
                children: [
                  BoxIconWidget(color: boxColor, iconPath: iconPath),
                ],
              ),
            ),
            Expanded(child: Container()),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  '${value}T',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    height: 0,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    color: Color(0xFF909090),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                )
              ],
            ),
            Expanded(child: Container()),
          ],
        ),
      ),
    );
  }
}
