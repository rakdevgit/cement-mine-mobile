import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:oremetrics/widgets/dashboard_top.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';

import '../../Provider/go_back_provider.dart';
import '../../Provider/weighbridge_dashboard_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/custom_snackbar.dart';
import '../../const/resizing.dart';
import '../../const/responsive.dart';
import '../../data/line_chart_data.dart';
import '../../models/weighbridge_dashboard_model.dart';
import '../../widgets/box_icon.dart';
import '../../widgets/custom_card.dart';
import '../drawer_screen/custom_drawer.dart';
import 'weighbridge_shift_dropdown.dart';

class StockpileWeighbridgeDashboard extends ConsumerStatefulWidget {
  const StockpileWeighbridgeDashboard({super.key});

  @override
  ConsumerState<StockpileWeighbridgeDashboard> createState() =>
      _StockpileWeighbridgeDashboardState();
}

class _StockpileWeighbridgeDashboardState
    extends ConsumerState<StockpileWeighbridgeDashboard> {
  final data = LineData();
  DateTime? lastBackPressTime;
  DateFormat dateFormat = DateFormat("MM/dd, hh:mma");
  WeighbridgeDashboardData? dashboardWeighbridgeListData;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        ref.refresh(
          getWeighbridgeDashboardProvider,
        );
      });
    });
  }

  String _extractTime(String dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) {
      return '0';
    }

    try {
      List<String> parts = dateTimeString.split(' ');
      if (parts.length >= 2) {
        return '${parts[parts.length - 2]} ${parts[parts.length - 1]}';
      }
      return '0';
    } catch (e) {
      return '0';
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final getWeighbridgeDasboardList =
        ref.watch(getWeighbridgeDashboardProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    getWeighbridgeDasboardList.when(
      data: (dashboardData) async {
        dashboardWeighbridgeListData = dashboardData?.data;
        print('&&&&&&&&&&&&&&&&& $dashboardData');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    // Future<bool> handleBackButtonPress() async {
    //   DateTime currentTime = DateTime.now();
    //   bool backButtonPressedOnce = lastBackPressTime == null ||
    //       currentTime.difference(lastBackPressTime!) >
    //           const Duration(seconds: 2);

    //   if (backButtonPressedOnce) {
    //     lastBackPressTime = currentTime;
    //     mySnackBar(text: 'Press back again to exit', context: context);
    //     return false;
    //   }

    //   return true;
    // }

    return Scaffold(
        appBar: AppBar(
          leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: const Icon(Icons.menu,color: Colors.black),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),
        ),
        drawer: const Drawer(
          child: CustomDrawer(),
        ),
        body: Responsive.isAndroid(context)
            ? Screen(
                children: [
                  // const SizedBox(height: 19),
                  const DashboardTopWidget(),
                  SizedBox(height: 20.h),
                  const Text(
                    'Weighbridge Dashbooard',
                    style: TextStyle(
                      color: Color(0xFF303030),
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  // const DashboardTargetCard(),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomCardWidget(
                        height: 85.0.h(),
                        width: 165.0.w(),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                        alignment: Alignment.center,
                                        width: 28.0.w(),
                                        height: 20.0.h(),
                                        decoration: ShapeDecoration(
                                          color: const Color(0xFFFFEECF),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                          ),
                                        ),
                                        child: const Text(
                                          'Wt',
                                          style: TextStyle(
                                            color: Color(0xFFC67E00),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            height: 0,
                                            fontFamily: 'Lato',
                                          ),
                                        )),
                                    SizedBox(width: 8.w),
                                    const Text(
                                      'Total Tonnage',
                                      style: TextStyle(
                                        color: Color(0xFF303030),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                        fontFamily: 'Lato',
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Text(
                                  '${dashboardWeighbridgeListData?.totalWeight ?? '0'}T',
                                  style: const TextStyle(
                                    color: Color(0xFFC67E00),
                                    fontSize: 26,
                                    fontWeight: FontWeight.w600,
                                    height: 0,
                                    fontFamily: 'Lato',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      CustomCardWidget(
                        height: 85.0.h(),
                        width: 165.0.w(),
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 25.0.w(),
                                      height: 18.0.h(),
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFFFF6DD),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                      child: const BoxIconWidget(
                                        color: Color(0xFFFFF6DD),
                                        iconPath:
                                            'assets/icons/yellowDumper.svg',
                                      ),
                                    ),
                                    SizedBox(width: 13.w),
                                    const Text(
                                      'Total Trips',
                                      style: TextStyle(
                                        color: Color(0xFF303030),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                        fontFamily: 'Lato',
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 12.h,
                                ),
                                Text(
                                  dashboardWeighbridgeListData
                                          ?.totalTripsWithWeightDone
                                          .toString() ??
                                      '',
                                  style: const TextStyle(
                                    color: Color(0xFFE76100),
                                    fontSize: 26,
                                    fontWeight: FontWeight.w600,
                                    height: 0,
                                    fontFamily: 'Lato',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  const Text(
                    'Grade wise Tonnage',
                    style: TextStyle(
                      color: Color(0xFF303030),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  // const LineChartCard()
                  Container(
                    height: 300.h,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Colors.grey, width: 2.0),
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: BarChart(
                      BarChartData(
                        // alignment: BarChartAlignment.spaceAround,
                        maxY: 9000,
                        minY: 0,
                        groupsSpace: 12,
                        barTouchData: BarTouchData(
                          enabled: true,
                        ),
                        backgroundColor: Colors.white,
                        titlesData: FlTitlesData(
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                // Define static labels
                                const labels = ['ROM1', 'ROM2', 'ROM3'];

                                // Map the index to the labels array
                                int index = (value ~/ 20).toInt();

                                if (index >= 0 && index < labels.length) {
                                  return SideTitleWidget(
                                    axisSide: meta.axisSide,
                                    child: Text(
                                      labels[index],
                                      style: const TextStyle(
                                        color: Color(0xFF9F9F9F),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Lato',
                                      ),
                                    ),
                                  );
                                } else {
                                  return const SizedBox();
                                }
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              getTitlesWidget: (double value, TitleMeta meta) {
                                switch (value.toInt()) {
                                  case 0:
                                  case 1000:
                                  case 2000:
                                  case 3000:
                                  case 4000:
                                  case 5000:
                                  case 6000:
                                  case 7000:
                                  case 8000:
                                  case 9000:
                                    // case 10000:
                                    return Text(value.toInt().toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF9F9F9F),
                                          fontSize: 9,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Lato',
                                          height: 0,
                                        ));
                                  default:
                                    return const SizedBox();
                                }
                              },
                              showTitles: true,
                              interval: 1000,
                              reservedSize: 31,
                            ),
                          ),
                        ),
                        gridData: const FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 1000),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          BarChartGroupData(
                            x: 0,
                            barRods: [
                              BarChartRodData(
                                  toY: dashboardWeighbridgeListData
                                          ?.rom1?.weight
                                          ?.toDouble() ??
                                      0.0,
                                  color: Colors.blue,
                                  width: 35.h,
                                  borderRadius: BorderRadius.zero),
                            ],
                          ),
                          BarChartGroupData(
                            x: 20,
                            barRods: [
                              BarChartRodData(
                                  toY: dashboardWeighbridgeListData
                                          ?.rom2?.weight
                                          ?.toDouble() ??
                                      0.0,
                                  color: Colors.green,
                                  width: 35.h,
                                  borderRadius: BorderRadius.zero),
                            ],
                          ),
                          BarChartGroupData(
                            x: 40,
                            barRods: [
                              BarChartRodData(
                                  toY: dashboardWeighbridgeListData
                                          ?.rom3?.weight
                                          ?.toDouble() ??
                                      0.0,
                                  color: Colors.purple,
                                  width: 35.h,
                                  borderRadius: BorderRadius.zero),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  const WeighbridgeShiftDropdown(),

                  SizedBox(height: 25.h),
                  const Text(
                    'Truck Loading Details',
                    style: TextStyle(
                      color: Color(0xFF303030),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        dateFormat.format(DateTime.now()).toString(),
                        style: const TextStyle(
                          color: Color.fromARGB(255, 139, 139, 139),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DataTable(
                    columnSpacing: 25.w,
                    columns: const [
                      DataColumn(
                        label: Text(
                          'No',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Truck Id',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Tonnage',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Time',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                    ],
                    rows: (dashboardWeighbridgeListData
                                    ?.latestInProgressTrips !=
                                null &&
                            dashboardWeighbridgeListData!
                                .latestInProgressTrips!.isNotEmpty)
                        ? dashboardWeighbridgeListData!.latestInProgressTrips!
                            .asMap()
                            .entries
                            .map((entry) {
                            int index = entry.key;
                            var trip = entry.value;

                            return DataRow(
                              cells: [
                                DataCell(Text(
                                  (index + 1).toString(),
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  trip.dumperNumber ?? 'No Dumper Number',
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  '${trip.weight ?? '0'}T',
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  _extractTime(trip.time ?? ''),
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                              ],
                            );
                          }).toList()
                        : [
                            const DataRow(cells: [
                              DataCell(Text('No Data')),
                              DataCell(Text('No Dumper Number')),
                              DataCell(Text('No Weight')),
                              DataCell(Text('No Time')),
                            ]),
                          ],
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        dashboardWeighbridgeListData
                                        ?.latestCompletedTripsPrevDay !=
                                    null &&
                                dashboardWeighbridgeListData!
                                    .latestCompletedTripsPrevDay!.isNotEmpty
                            ? dashboardWeighbridgeListData!
                                    .latestCompletedTripsPrevDay!.first.time ??
                                'No Date'
                            : 'No Date Found',
                        style: const TextStyle(
                          color: Color.fromARGB(255, 139, 139, 139),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),

                  DataTable(
                    columnSpacing: 25.w,
                    columns: const [
                      DataColumn(
                        label: Text(
                          'No',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Truck Id',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Tonnage',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Time',
                          style: TextStyle(
                              color: Color(0xFFC1C1C1),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 0,
                              fontFamily: 'Lato'),
                        ),
                      ),
                    ],
                    rows: dashboardWeighbridgeListData
                                ?.latestCompletedTripsPrevDay !=
                            null
                        ? dashboardWeighbridgeListData!
                            .latestCompletedTripsPrevDay!
                            .asMap()
                            .entries
                            .map((entry) {
                            int index = entry.key;
                            var trip = entry.value;
                            print(
                                '++++++++++++++++++++++++++++++ $dashboardWeighbridgeListData');

                            return DataRow(
                              cells: [
                                DataCell(Text(
                                  (index + 1).toString(),
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  trip.dumperNumber ?? 'No Dumper Number',
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  '${trip.weight ?? '0'}T',
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                                DataCell(Text(
                                  _extractTime(trip.time ?? ''),
                                  style: const TextStyle(
                                      color: Color(0xFF606060),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 0,
                                      fontFamily: 'Lato'),
                                )),
                              ],
                            );
                          }).toList()
                        : [
                            // Fallback if `latestInProgressTrips` is null or empty
                            const DataRow(cells: [
                              DataCell(Text('No Data')),
                              DataCell(Text('No Dumper Number')),
                              DataCell(Text('No Weight')),
                              DataCell(Text('No Time')),
                            ]),
                          ],
                  ),
                  SizedBox(height: 20.h),
                ],
              )
            : Container(
                decoration: const BoxDecoration(color: Colors.red),
              ));
  }
}
