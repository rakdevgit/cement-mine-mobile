import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/screens/drawer_screen/custom_drawer.dart';
import 'package:oremetrics/widgets/dashboard_top.dart';
import 'package:oremetrics/widgets/line_chart_card.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';

import '../../Provider/go_back_provider.dart';
import '../../Provider/stockpile_dashboard_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/custom_snackbar.dart';
import '../../const/resizing.dart';
import '../../const/responsive.dart';
import '../../data/line_chart_data.dart';
import '../../models/stockpile_dashboard_model.dart';
import '../../widgets/box_icon.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/liner_progess.dart';
import 'package:pie_chart/pie_chart.dart';
import '../Stockpile Supervisor Screen/stockpile_shift_dropdown.dart';
import 'dropdown_feeding.dart';

class ProcessingPlantDashboard extends ConsumerStatefulWidget {
  const ProcessingPlantDashboard({super.key});

  @override
  ConsumerState<ProcessingPlantDashboard> createState() =>
      _ProcessingPlantDashboardState();
}

class _ProcessingPlantDashboardState
    extends ConsumerState<ProcessingPlantDashboard> {
  StockpileDashboardData? dashboardListData;
  DateTime? lastBackPressTime;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          ref.refresh(
            getStockpileDashboardProvider,
          );
        });
      }
    });
  }

  final dataMapForGradeWiseMinerals = <String, double>{
    "Rom1": 0,
    "Rom2": 0,
    "Rom3": 0,
    "Target": 0,
  };

  final colorListForGradeWiseMinerals = <Color>[
    const Color(0xFFF7CA40),
    const Color(0xFF8C5F00),
    const Color(0xFFF76140),
    const Color(0xFF909090),
  ];

  final dataMapForGradewiseMineralsDispatched = <String, double>{
    "dispatchedRom1": 0,
    "dispatchedRom2": 0,
    "dispatchedRom3": 0,
    "Target": 0,
  };

  final colorListForGradewiseMineralsDispatched = <Color>[
    const Color(0xFFF7CA40),
    const Color(0xFF8C5F00),
    const Color(0xFFF76140),
    const Color(0xFF909090),
  ];

  Future<bool> handleBackButtonPress() async {
    DateTime currentTime = DateTime.now();
    bool backButtonPressedOnce = lastBackPressTime == null ||
        currentTime.difference(lastBackPressTime!) > const Duration(seconds: 2);

    if (backButtonPressedOnce) {
      lastBackPressTime = currentTime;
      mySnackBar(text: 'Press back again to exit', context: context);
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getStockpileDasboardList = ref.watch(getStockpileDashboardProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    getStockpileDasboardList.when(
      data: (getDashboardData) async {
        dashboardListData = getDashboardData?.data;
        print('=()()()()()()()()()()() $getDashboardData');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    double rom1 =
        double.tryParse(dashboardListData?.rom1?.weight.toString() ?? '0') ??
            0.0;

    double rom2 =
        double.tryParse(dashboardListData?.rom2?.weight.toString() ?? '0') ??
            0.0;

    double rom3 =
        double.tryParse(dashboardListData?.rom3?.weight.toString() ?? '0') ??
            0.0;

    dataMapForGradeWiseMinerals["Rom1"] = rom1;
    dataMapForGradeWiseMinerals["Rom2"] = rom2;
    dataMapForGradeWiseMinerals["Rom3"] = rom3;

    double dispatchedRom1 = double.tryParse(
            dashboardListData?.rom1?.dispatchWeight.toString() ?? '0') ??
        0.0;

    double dispatchedRom2 = double.tryParse(
            dashboardListData?.rom2?.dispatchWeight.toString() ?? '0') ??
        0.0;

    double dispatchedRom3 = double.tryParse(
            dashboardListData?.rom3?.dispatchWeight.toString() ?? '0') ??
        0.0;

    dataMapForGradewiseMineralsDispatched["dispatchedRom1"] = dispatchedRom1;
    dataMapForGradewiseMineralsDispatched["dispatchedRom2"] = dispatchedRom2;
    dataMapForGradewiseMineralsDispatched["dispatchedRom3"] = dispatchedRom3;

    return Scaffold(
        appBar: AppBar(
          leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: const Icon(Icons.menu, color: Colors.black),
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
                    'Plant Feeding Dashboard',
                    style: TextStyle(
                      color: Color(0xFF303030),
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  // const DashboardTargetCard(),
                  Column(
                    children: [
                      Container(
                        width: 370.0.w(),
                        height: 170.0.h(),
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(
                              color: Color(0xFFD9D9D9),
                              width: 1,
                            ),
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/images/icon1.png',
                                    height: 50.0,
                                  ),
                                  // const SizedBox(width: 1),
                                  const Text(
                                    'Stockpile Balance',
                                    style: TextStyle(
                                      color: Color(0xFF1E1E1E),
                                      fontSize: 18,
                                      fontFamily: 'Lato',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 7),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  CustomCardWidget(
                                    height: 90.0.h(),
                                    width: 160.0.w(),
                                    color: const Color(0xFFE4F4FF),
                                    child: Container(
                                      margin: const EdgeInsets.all(8),
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Text(
                                              'Opening balance',
                                              style: TextStyle(
                                                color: Color(0xFF606060),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                                fontFamily: 'Lato',
                                              ),
                                            ),
                                            SizedBox(
                                              height: 12.h,
                                            ),
                                            const Text(
                                              '${'00.00'}T',
                                              style: const TextStyle(
                                                color: Color(0xFF0095FF),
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
                                    height: 90.0.h(),
                                    width: 160.0.w(),
                                    color: const Color(0xFFFFF6EC),
                                    child: Container(
                                      margin: const EdgeInsets.all(8),
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Text(
                                              'Closing balance',
                                              style: TextStyle(
                                                color: Color(0xFF606060),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                                fontFamily: 'Lato',
                                              ),
                                            ),
                                            SizedBox(
                                              height: 12.h,
                                            ),
                                            const Text(
                                              '${'000.00'}T',
                                              style: TextStyle(
                                                color: Color(0xFFFF8F0D),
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
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomCardWidget(
                            height: 130.0.h(),
                            width: 171.0.w(),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      child: Image.asset(
                                        'assets/images/icon3.png',
                                        height: 45.0,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 117.0.w(),
                                      child: const Text(
                                        'Total Minerals Loaded',
                                        style: TextStyle(
                                          color: Color(0xFF303030),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                          fontFamily: 'Lato',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 12.h,
                                ),
                                const Text(
                                  '${'000.00'}',
                                  style: TextStyle(
                                    color: Color(0xFFF7CA40),
                                    fontSize: 26,
                                    fontWeight: FontWeight.w700,
                                    height: 0,
                                    fontFamily: 'Lato',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CustomCardWidget(
                            height: 130.0.h(),
                            width: 171.0.w(),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      child: Image.asset(
                                        'assets/images/icon4.png',
                                        height: 45.0,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100.0.w(),
                                      child: const Text(
                                        'Total Trips Loaded',
                                        style: TextStyle(
                                          color: Color(0xFF303030),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                          fontFamily: 'Lato',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 12.h,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${dashboardListData?.totalTrips ?? '0'}',
                                      style: const TextStyle(
                                        color: Color(0xFF606060),
                                        fontSize: 26,
                                        fontWeight: FontWeight.w600,
                                        height: 0,
                                        fontFamily: 'Lato',
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    const Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '${'000.00'}',
                                          style: TextStyle(
                                            color: Color(0xFF43BF57),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            height: 0,
                                            fontFamily: 'Lato',
                                          ),
                                        ),
                                        Text('/'),
                                        Text(
                                          '${'000.00'}',
                                          style: TextStyle(
                                            color: Color(0xFFE76100),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            height: 0,
                                            fontFamily: 'Lato',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      Container(
                        height: 133.0.h(),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFD9D9D9),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, top: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 27.h,
                                    width: 27.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFEDC8),
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: Icon(
                                      Icons.diamond_outlined,
                                      size: 23.w,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                  SizedBox(width: 5.w),
                                  const Text(
                                    "Grade wise Material Loaded",
                                    style: TextStyle(
                                        fontSize: 17,
                                        color: Color(0xFF303030),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Lato',
                                        height: 0),
                                  ),
                                ],
                              ),
                              // const Spacer(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                // crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${'000.00'}T',
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: Color(0xFFF7CA40),
                                            fontWeight: FontWeight.w700,
                                            fontFamily: 'Lato',
                                            height: 2),
                                      ),
                                      Text(
                                        'ROM 1',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                      Text(
                                        'Stockpile 1',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 3.w),
                                    height: 55.h,
                                    child: const VerticalDivider(
                                      color: Colors.grey,
                                      thickness: 1,
                                    ),
                                  ),
                                  const Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${'000.00'}T',
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: Color(0xFF8C5F00),
                                            fontWeight: FontWeight.w700,
                                            fontFamily: 'Lato',
                                            height: 2),
                                      ),
                                      Text(
                                        'ROM 2',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                      Text(
                                        'Stockpile 2',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 3.w),
                                    height: 55.h,
                                    child: const VerticalDivider(
                                      color: Colors.grey,
                                      thickness: 1,
                                    ),
                                  ),
                                  const Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${'000.00'}T',
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: Color(0xFFF76140),
                                            fontWeight: FontWeight.w700,
                                            fontFamily: 'Lato',
                                            height: 2),
                                      ),
                                      Text(
                                        'ROM 3',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                      Text(
                                        'Stockpile 3',
                                        style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF606060),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    // height: 80.h,
                                    width: 65.w,
                                    child: PieChart(
                                      dataMap: dataMapForGradeWiseMinerals,
                                      colorList: colorListForGradeWiseMinerals,
                                      // totalValue: double.tryParse(
                                      //         materialSupervisordDashboardData
                                      //                 ?.target ??
                                      //             '0') ??
                                      //     0.0,
                                      chartType: ChartType.ring,
                                      ringStrokeWidth: 10,
                                      degreeOptions: const DegreeOptions(
                                          totalDegrees: 360, initialAngle: 85),
                                      legendOptions: const LegendOptions(
                                          showLegends: false),
                                      chartValuesOptions:
                                          const ChartValuesOptions(
                                              showChartValues: false),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 3.h,
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Container(
                        height: 136.0.h(),
                        // width: 158.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFD9D9D9),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, top: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 25.h,
                                    width: 25.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFE0C8),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Image.asset(
                                      'assets/images/icon4.png',
                                      height: 50.0,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    "Grade wise Trips Loaded",
                                    style: TextStyle(
                                        fontSize: 17,
                                        color: Color(0xFF303030),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Lato',
                                        height: 0),
                                  ),
                                ],
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 18.h, right: 25.w),
                                child: Row(
                                  // crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    const Column(
                                      children: [
                                        Text(
                                          '${'0'}',
                                          style: TextStyle(
                                              fontSize: 23,
                                              color: Color(0xFFA6946B),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Lato',
                                              height: 1.5),
                                        ),
                                        Text(
                                          'ROM 1',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF606060),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                        Text(
                                          'Stockpile 1',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF606060),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      height: 50.h,
                                      child: const VerticalDivider(
                                        color: Colors.grey,
                                        thickness: 1,
                                      ),
                                    ),
                                    const Column(
                                      children: [
                                        Text(
                                          '${'0'}',
                                          style: TextStyle(
                                              fontSize: 23,
                                              color: Color(0xFFC1A15B),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Lato',
                                              height: 1.5),
                                        ),
                                        Text(
                                          'ROM 2',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF909090),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                        Text(
                                          'Stockpile 2',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF909090),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      height: 50.h,
                                      child: const VerticalDivider(
                                        color: Colors.grey,
                                        thickness: 1,
                                      ),
                                    ),
                                    const Column(
                                      children: [
                                        Text(
                                          '${'0'}',
                                          style: TextStyle(
                                              fontSize: 23,
                                              color: Color(0xFFE0AC3C),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Lato',
                                              height: 1.5),
                                        ),
                                        Text(
                                          'ROM 3',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF909090),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                        Text(
                                          'Stockpile 3',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF909090),
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Lato',
                                              height: 0),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      const FeedingShiftDropdown(),
                    ],
                  ),
                  SizedBox(height: 30.h),
                ],
              )
            : Container(
                decoration: const BoxDecoration(color: Colors.red),
              ));
  }
}
