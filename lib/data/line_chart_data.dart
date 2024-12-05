import 'package:fl_chart/fl_chart.dart';

class LineData {
  final spots = const [
    FlSpot(0, 50),
    FlSpot(6, 35),
    FlSpot(12, 45),
    FlSpot(18, 55),
    FlSpot(24, 50),
    FlSpot(30, 45),
    FlSpot(36, 55),
    FlSpot(42, 60),
    FlSpot(48, 63),
    FlSpot(54, 50),
    FlSpot(60, 59),
    FlSpot(66, 45),
    FlSpot(72, 56),
    FlSpot(78, 60),
    FlSpot(84, 66),
    FlSpot(90, 50),
    FlSpot(96, 40),
    FlSpot(102, 35),
    FlSpot(108, 45),
    FlSpot(120, 50),
  ];

  final actual = const [
    FlSpot(0, 50),
    FlSpot(6, 70),
    FlSpot(12, 80),
    FlSpot(18, 75),
    FlSpot(24, 69),
    FlSpot(30, 60),
    FlSpot(36, 70),
    FlSpot(42, 65),
    FlSpot(48, 75),
    FlSpot(54, 80),
    FlSpot(60, 85),
    FlSpot(66, 75),
    FlSpot(72, 65),
    FlSpot(78, 76),
    FlSpot(84, 66),
    FlSpot(90, 72),
    FlSpot(96, 55),
    FlSpot(102, 45),
    FlSpot(108, 35),
    FlSpot(120, 50),
  ];

  final leftTitle = {
    0: '0',
    20: '20',
    40: '40',
    60: '60',
    80: '80',
    100: '100',
  };

  final bottomTitle = {
    0: '8am',
    20: '9am',
    40: '10am ',
    60: '11am',
    80: '12am',
    100: '1pm',
    120: '2pm',
  };

  final barLeftTitle = {
    0: '0',
    50: '50',
    100: '100 ',
    150: '150 ',
    200: '200 ',
    250: '250 ',
    300: '300 ',
  };

  final barBottomTitle = {
    0: 'Rom1',
    20: 'Rom2',
    40: 'Rom3',

  };
}
