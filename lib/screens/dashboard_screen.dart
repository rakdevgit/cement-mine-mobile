// import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/screens/drawer_screen/custom_drawer.dart';
import 'package:resize/resize.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

import '../Provider/get_end_shift_data_provider.dart';
import '../Provider/go_back_provider.dart';
import '../Provider/initial_form_provider.dart';
import '../Provider/material_supervisord_dashboard_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/appPrint.dart';
import '../const/custom_snackbar.dart';
import '../const/responsive.dart';
import '../models/MaterialSupervisordDashboardModel.dart';
import '../models/get_shift_data_Model.dart';
import '../widgets/dashboard_top.dart';
import '../widgets/page.dart';
import '../widgets/shift_dropdown.dart';
import 'package:pie_chart/pie_chart.dart';
import '../../const/resizing.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  final RefreshController refreshController = RefreshController();
  String material = 'Mineral';
  bool isLoading = false;
  DateTime? lastBackPressTime;
  MaterialSupervisordDashboardData? materialSupervisordDashboardData;
  GetShiftDataModel? shiftData;
  String? shiftDataId;
  bool isShowDropdown = false;
  DateTime? startTime;

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<String?> getShiftId() async {
    return await AppSharedPrefrence().getMaterialExtractionShiftId();
  }

  Stream<String> getTimerStream(Duration duration) async* {
    DateTime start = startTime ?? DateTime.now();
    int totalSeconds = DateTime.now().difference(start).inSeconds;
    int maxSeconds = duration.inSeconds;
    while (totalSeconds <= maxSeconds) {
      Duration elapsed = Duration(seconds: totalSeconds);
      String formattedTime =
          "${elapsed.inHours.toString().padLeft(2, '0')}:${(elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(elapsed.inSeconds % 60).toString().padLeft(2, '0')}";
      yield formattedTime;
      await Future.delayed(Duration(seconds: 1));
      totalSeconds++;
    }
  }

  void showShiftEndedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Shift Ended'),
          content: Text('Your shift has ended.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> init() async {
    try {
      await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
      print('LatLong stored successfully');
    } catch (e) {
      print('Error storing LatLong: $e');
    }
    String? startTimeString =
        await AppSharedPrefrence.appSharedPrefrence.getStartTime();
    if (startTimeString != null) {
      try {
        startTime = DateTime.parse(startTimeString);
      } catch (e) {
        print('Error parsing start time: $e');
        startTime = DateTime.now();
        await AppSharedPrefrence.appSharedPrefrence
            .setStartTime(startTime!.toIso8601String());
      }
    } else {
      startTime = DateTime.now();
      await AppSharedPrefrence.appSharedPrefrence
          .setStartTime(startTime!.toIso8601String());
    }
    // await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
    shiftDataId = await getShiftId();
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? latLong = prefs.getString('latLong');
    // if (latLong == 'true') {
    //   await prefs.setString('latLong', 'false');
    // }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          ref.refresh(getAllMaterialSupervisordDashboardProvider);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    // dataMapForMineralExtraction ========================================
    final formdata = ref.watch(initialFormProvider);

    final getEndShiftData =
        ref.watch(getEndShiftDataProvider(shiftDataId ?? ''));

    getEndShiftData.when(
      data: (endShiftData) async {
        shiftData = endShiftData;
        appPrint(')))))))))))))) ${shiftData?.data?.id}');
        isShowDropdown = true;
        if (shiftDataId?.isEmpty == true) {
          isShowDropdown = true;
        }
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    final dataMapForMineralExtraction = <String, double>{
      "Mineral Extracted": 0,
      "Target": 0,
    };

    final colorListForMineralExtraction = <Color>[
      const Color(0xFFF7CA40),
      const Color(0xFF909090),
    ];

    double calculatePercentage(String? mineralExtracted, String? target) {
      // Parse strings to double
      final double extracted = double.tryParse(mineralExtracted ?? '0') ?? 0;
      final double targetValue = double.tryParse(target ?? '0') ?? 0;

      if (targetValue == 0) {
        return 0.0;
      }

      return (extracted / targetValue) * 100;
    }

    // dataMapForWasteDumped ===============================================

    final dataMapForWasteDumped = <String, double>{
      "Waste Extracted": 0,
      "Target": 0,
    };

    final colorListForWasteDumped = <Color>[
      const Color(0xFF8B5200),
      const Color(0xFF909090),
    ];

    // dataMapForTotalhandling ================================================

    final dataMapForTotalhandling = <String, double>{
      "Waste Extracted": 0,
      "Mineral Extract": 0,
      "Target": 0,
    };

    final colorListForTotalhandling = <Color>[
      const Color(0xFF46677D),
      const Color(0xFFF7CA40),
      const Color(0xFF909090),
    ];

    // dataMapForGradeWiseMinerals =============================================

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

    formdata.when(
      data: (completeData) {
        material = completeData?.data?.material?.first ?? 'Mineral';
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    Future<bool> handleBackButtonPress() async {
      DateTime currentTime = DateTime.now();
      bool backButtonPressedOnce = lastBackPressTime == null ||
          currentTime.difference(lastBackPressTime!) >
              const Duration(seconds: 2);

      if (backButtonPressedOnce) {
        lastBackPressTime = currentTime;
        mySnackBar(text: 'Press back again to exit', context: context);
        return false;
      }

      return true;
    }

    final getMaterialSupervisordDashboard =
        ref.watch(getAllMaterialSupervisordDashboardProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    getMaterialSupervisordDashboard.when(
      data: (completeDumpersData) async {
        materialSupervisordDashboardData = completeDumpersData?.data;
        appPrint(
            'materialSupervisordDashboardData $materialSupervisordDashboardData');

        // ========================= dataMapForMineralExtraction =================================

        double extracted = double.tryParse(materialSupervisordDashboardData
                    ?.mineralExtracted
                    ?.toString() ??
                '0') ??
            0;

        dataMapForMineralExtraction["Target"] = double.tryParse(
                materialSupervisordDashboardData?.target?.toString() ?? '0') ??
            0;

        dataMapForMineralExtraction["Mineral Extracted"] = extracted;
        dataMapForMineralExtraction["target"] = extracted;

        // ========================= dataMapForWasteDumped =================================

        double waste = double.tryParse(
                materialSupervisordDashboardData?.wasteExtracted?.toString() ??
                    '0') ??
            0.0;

        dataMapForWasteDumped["Target"] = double.tryParse(
                materialSupervisordDashboardData?.wasteTarget?.toString() ??
                    '0') ??
            0;

        dataMapForWasteDumped["Waste Extracted"] = waste;
        dataMapForWasteDumped["target"] = waste;

        // ========================= dataMapForTotalhandling =================================

        double waste1 = double.tryParse(
                materialSupervisordDashboardData?.wasteExtracted?.toString() ??
                    '0') ??
            0.0;

        double minerlas = double.tryParse(materialSupervisordDashboardData
                    ?.mineralExtracted
                    ?.toString() ??
                '0') ??
            0.0;

        dataMapForTotalhandling["Waste Extracted"] = waste1;
        dataMapForTotalhandling["Mineral Extract"] = minerlas;

        // ========================= dataMapForGradeWiseMinerals =================================

        double rom1 = double.tryParse(
                materialSupervisordDashboardData?.rom1?.rom1Weight.toString() ??
                    '0') ??
            0.0;

        double rom2 = double.tryParse(
                materialSupervisordDashboardData?.rom2?.rom2Weight.toString() ??
                    '0') ??
            0.0;

        double rom3 = double.tryParse(
                materialSupervisordDashboardData?.rom3?.rom3Weight.toString() ??
                    '0') ??
            0.0;

        dataMapForGradeWiseMinerals["Rom1"] = rom1;
        dataMapForGradeWiseMinerals["Rom2"] = rom2;
        dataMapForGradeWiseMinerals["Rom3"] = rom3;
      },
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) {
        print(error);
      },
    );

    return Scaffold(
        appBar: AppBar(
          leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: const Icon(Icons.menu_rounded, color: Colors.black),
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
                  // const SizedBox(height: 10),
                  const DashboardTopWidget(isLogedIn: false),
                  SizedBox(height: 20.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Material Extraction Dashboard',
                        style: TextStyle(
                          color: Color(0xFF303030),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Lato',
                          height: 0,
                        ),
                      ),
                      SizedBox(width: 10.h),
                      Text(
                        shiftData?.data?.section ?? '',
                        style: const TextStyle(
                          color: Color(0xFF303030),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Lato',
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 169.0.h(),
                        width: 172.0.w(),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          margin: EdgeInsets.only(left: 9.h, top: 5.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 25.h,
                                width: 25.w,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF3CD),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/stone.svg',
                                  fit: BoxFit.contain,
                                  alignment: Alignment.center,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              const Text(
                                'Mineral Extraction',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                              const Text(
                                'Actual Vs Planned',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${materialSupervisordDashboardData?.mineralExtracted?.toString() ?? '0'}T',
                                          style: TextStyle(
                                              fontSize: 19.0.sp(),
                                              color: Color(0xFFF7CA40),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Lato',
                                              height: 1.5),
                                        ),
                                        Container(
                                          margin:
                                              const EdgeInsets.only(right: 15),
                                          child: Text(
                                            '/${materialSupervisordDashboardData?.target ?? '0'
                                                ''}',
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Color(0xFF909090),
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    height: 88.0.h(),
                                    // width: 70.0.w(),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        SizedBox(
                                          // height: 60.h,
                                          width: 60.w,
                                          child: PieChart(
                                            dataMap:
                                                dataMapForMineralExtraction,
                                            colorList:
                                                colorListForMineralExtraction,
                                            chartType: ChartType.ring,
                                            ringStrokeWidth: 5,
                                            totalValue: double.tryParse(
                                                    materialSupervisordDashboardData
                                                            ?.target ??
                                                        '0') ??
                                                0.0,
                                            degreeOptions: const DegreeOptions(
                                                totalDegrees: 360,
                                                initialAngle: 255),
                                            legendOptions: const LegendOptions(
                                                showLegends: false),
                                            chartValuesOptions:
                                                const ChartValuesOptions(
                                                    showChartValues: false),
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            '${materialSupervisordDashboardData?.percentageComplete?.toString() ?? '0'}%',
                                            style: const TextStyle(
                                                fontSize: 11,
                                                color: Color(0xFF909090),
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 169.0.h(),
                        width: 172.0.w(),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(left: 9, top: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 24.h,
                                width: 24.w,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFE8C7),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/waste.svg',
                                  fit: BoxFit.contain,
                                  alignment: Alignment.center,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Waste Dumped',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                              const Text(
                                'Actual Vs Planned',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),

                              // SizedBox(
                              //   height: 85.0.h(),
                              //   // width: 70.0.w(),
                              //   child: Center(
                              //     child: Text(
                              //       '${materialSupervisordDashboardData?.wasteExtracted?.toString() ?? '0'}cu.m',
                              //       style: const TextStyle(
                              //           fontSize: 25,
                              //           color: Color(0xFF8B5200),
                              //           fontWeight: FontWeight.w700,
                              //           fontFamily: 'Lato',
                              //           height: 0),
                              //     ),
                              //   ),
                              // ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${materialSupervisordDashboardData?.wasteExtracted?.toString() ?? '0'}cu.m',
                                          style: TextStyle(
                                              fontSize: 16.0.sp(),
                                              color: Color(0xFF8B5200),
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Lato',
                                              height: 1.5),
                                        ),
                                        Container(
                                          margin:
                                              const EdgeInsets.only(right: 15),
                                          child: Text(
                                            '/${materialSupervisordDashboardData?.wasteTarget ?? '0'
                                                ''}',
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: Color(0xFF909090),
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    height: 88.0.h(),
                                    // width: 70.0.w(),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        SizedBox(
                                          // height: 60.h,
                                          width: 60.w,
                                          child: PieChart(
                                            dataMap: dataMapForWasteDumped,
                                            colorList: colorListForWasteDumped,
                                            chartType: ChartType.ring,
                                            ringStrokeWidth: 5,
                                            totalValue: double.tryParse(
                                                    materialSupervisordDashboardData
                                                            ?.wasteTarget ??
                                                        '0') ??
                                                0.0,
                                            degreeOptions: const DegreeOptions(
                                                totalDegrees: 360,
                                                initialAngle: 255),
                                            legendOptions: const LegendOptions(
                                                showLegends: false),
                                            chartValuesOptions:
                                                const ChartValuesOptions(
                                                    showChartValues: false),
                                          ),
                                        ),
                                        Center(
                                          child: Text(
                                            '${materialSupervisordDashboardData?.percentageWasteComplete?.toString() ?? '0'}%',
                                            style: const TextStyle(
                                                fontSize: 10.5,
                                                color: Color(0xFF909090),
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Container(
                    height: 135.h,
                    // width: 158.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      margin: const EdgeInsets.only(left: 10, top: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 27.h,
                                width: 27.w,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC9E9FF),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Icon(
                                  Icons.functions,
                                  size: 23.w,
                                  color: Colors.blueGrey,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Text(
                                "Total Handling",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                              const SizedBox(width: 5),
                              const Text(
                                "(Minerals + Waste)",
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF979797),
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 23.h),
                            child: Row(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${materialSupervisordDashboardData?.miniralinTotalHandle ?? '0'}cu.m',
                                      style: TextStyle(
                                          fontSize: 18.0.sp(),
                                          color: Color(0xFFF7CA40),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Lato',
                                          height: 1.5),
                                    ),
                                    const Text(
                                      'Minerals',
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
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 8.0.w()),
                                  height: 50.h,
                                  child: const VerticalDivider(
                                    color: Colors.grey,
                                    thickness: 1,
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '${materialSupervisordDashboardData?.wasteExtracted?.toString() ?? '0'}cu.m',
                                      style: TextStyle(
                                          fontSize: 18.0.sp(),
                                          color: Color(0xFF46677D),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Lato',
                                          height: 1.5),
                                    ),
                                    const Text(
                                      'Waste',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF606060),
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Lato',
                                          height: 0),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 60.w,
                                      child: PieChart(
                                        dataMap: dataMapForTotalhandling,
                                        colorList: colorListForTotalhandling,
                                        chartType: ChartType.ring,
                                        ringStrokeWidth: 8,
                                        degreeOptions: const DegreeOptions(
                                            totalDegrees: 360,
                                            initialAngle: 265),
                                        // totalValue: double.tryParse(
                                        //         materialSupervisordDashboardData
                                        //                 ?.target ??
                                        //             '0') ??
                                        //     0.0,
                                        legendOptions: const LegendOptions(
                                            showLegends: false),
                                        chartValuesOptions:
                                            const ChartValuesOptions(
                                                showChartValues: false),
                                      ),
                                    ),
                                    // const Center(
                                    //   child: Text(
                                    //     '${(50)}%',
                                    //     style: TextStyle(
                                    //         fontSize: 12,
                                    //         color: Color(0xFF909090),
                                    //         fontWeight: FontWeight.w500,
                                    //         fontFamily: 'Lato',
                                    //         height: 0),
                                    //   ),
                                    // ),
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
                  Container(
                    height: 115.h,
                    // width: 158.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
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
                                child: SvgPicture.asset(
                                  'assets/icons/yellowDumper.svg',
                                  // fit: BoxFit.contain,
                                  width: 10,
                                  height: 10,
                                  alignment: Alignment.center,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Text(
                                "Truck Trips",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 18.h, right: 25.w),
                            child: Row(
                              // crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      materialSupervisordDashboardData
                                              ?.truckTrips
                                              .toString() ??
                                          '0',
                                      style: const TextStyle(
                                          fontSize: 23,
                                          color: Color(0xFFE76100),
                                          fontWeight: FontWeight.w700,
                                          fontFamily: 'Lato',
                                          height: 1.5),
                                    ),
                                    const Text(
                                      'Total Trips',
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
                                Column(
                                  children: [
                                    Text(
                                      materialSupervisordDashboardData
                                              ?.mineralTrips
                                              .toString() ??
                                          '0',
                                      style: const TextStyle(
                                          fontSize: 18,
                                          color: Color(0xFF606060),
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Lato',
                                          height: 2),
                                    ),
                                    const Text(
                                      'Minerals',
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
                                Column(
                                  children: [
                                    Text(
                                      materialSupervisordDashboardData
                                              ?.wasteTrips
                                              .toString() ??
                                          '0',
                                      style: const TextStyle(
                                          fontSize: 17,
                                          color: Color(0xFF606060),
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Lato',
                                          height: 2.1),
                                    ),
                                    const Text(
                                      'Waste',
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
                  Container(
                    height: 140.h,
                    width: 158.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 10, top: 12),
                          child: Row(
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
                                "Grade wise Minerals",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF303030),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Lato',
                                    height: 0),
                              ),
                            ],
                          ),
                        ),
                        // const Spacer(),
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          // margin: const EdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${materialSupervisordDashboardData?.rom1?.rom1Weight ?? '0'}T',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFF7CA40),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Lato',
                                        height: 2),
                                  ),
                                  const Text(
                                    'ROM 1',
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
                                margin: EdgeInsets.symmetric(horizontal: 5.w),
                                height: 55.h,
                                child: const VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${materialSupervisordDashboardData?.rom2?.rom2Weight ?? '0'}T',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF8C5F00),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Lato',
                                        height: 2),
                                  ),
                                  const Text(
                                    'ROM 2',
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
                                margin: EdgeInsets.symmetric(horizontal: 5.w),
                                height: 55.h,
                                child: const VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${materialSupervisordDashboardData?.rom3?.rom3Weight ?? ''}T',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFF76140),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Lato',
                                        height: 2),
                                  ),
                                  const Text(
                                    'ROM 3',
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF606060),
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'Lato',
                                        height: 0),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(top: 5),
                                    child: SizedBox(
                                      // height: 70.h,
                                      width: 60.w,
                                      child: PieChart(
                                        dataMap: dataMapForGradeWiseMinerals,
                                        colorList:
                                            colorListForGradeWiseMinerals,
                                        // totalValue: double.tryParse(
                                        //         materialSupervisordDashboardData
                                        //                 ?.target ??
                                        //             '0') ??
                                        //     0.0,
                                        chartType: ChartType.ring,
                                        degreeOptions: const DegreeOptions(
                                            totalDegrees: 360,
                                            initialAngle: 270),
                                        ringStrokeWidth: 9,
                                        legendOptions: const LegendOptions(
                                            showLegends: false),
                                        chartValuesOptions:
                                            const ChartValuesOptions(
                                                showChartValues: false),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Container(
                                    margin: const EdgeInsets.only(
                                      right: 5,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${materialSupervisordDashboardData?.rom1?.percentage ?? '0'}%',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFFF7CA40),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0,
                                          ),
                                        ),
                                        SizedBox(width: 2.w),
                                        const Text(
                                          '/',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0,
                                          ),
                                        ),
                                        SizedBox(width: 2.w),
                                        Text(
                                          '${materialSupervisordDashboardData?.rom2?.percentage ?? '0'}%',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFF8C5F00),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0,
                                          ),
                                        ),
                                        SizedBox(width: 2.w),
                                        const Text(
                                          '/',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0,
                                          ),
                                        ),
                                        SizedBox(width: 2.w),
                                        Text(
                                          '${materialSupervisordDashboardData?.rom3?.percentage ?? '0'}%',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Color(0xFFF76140),
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Lato',
                                            height: 0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    children: [
                      Container(
                        height: 27.h,
                        width: 27.w,
                        decoration: BoxDecoration(
                          // color: const Color(0xFFFFEDC8),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset(
                          'assets/images/group.png',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        "Equipment Overview",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Container(
                    height: 225.0.h(),
                    // width: 158.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            shiftData?.data?.loadingUnit?.unitId ?? '',
                            style: const TextStyle(
                                fontSize: 16,
                                color: Color(0xFF303030),
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Lato',
                                height: 0),
                          ),
                          const Divider(
                            color: Colors.grey,
                            thickness: 1,
                            // endIndent: 10,
                          ),
                          Column(
                            children: [
                              Container(
                                height: 48.0.h(),
                                // width: 308.0.w(),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F9F9),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Container(
                                  margin: EdgeInsets.all(8.h),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 27.h,
                                            width: 27.w,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFCCF3FF),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: SvgPicture.asset(
                                              'assets/icons/ionspeedometer.svg',
                                              width: 23.w,
                                              height: 23.h,
                                            ),
                                          ),
                                          SizedBox(width: 5.w),
                                          Text(
                                            shiftData?.data?.hourMeterStart ??
                                                '0',
                                            style: const TextStyle(
                                                fontSize: 20,
                                                color: Color(0xFF1292BB),
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                          SizedBox(width: 2.w),
                                          Text(
                                            '/${shiftData?.data?.hourMeterEnd ?? '0'}',
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF606060),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                          const Spacer(),
                                          const Text(
                                            "Hr-meter Reading",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF303030),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 5.h),
                              Container(
                                height: 48.0.h(),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F9F9),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Container(
                                  margin: EdgeInsets.all(8.h),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 27.h,
                                            width: 27.w,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFE2C8),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: SvgPicture.asset(
                                              'assets/icons/iconsclock.svg',
                                              width: 23.w,
                                              height: 23.h,
                                            ),
                                          ),
                                          SizedBox(width: 5.w),
                                          Text(
                                            shiftData?.idleTime ?? '',
                                            style: const TextStyle(
                                                fontSize: 20,
                                                color: Color(0xFFDD6B01),
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                          SizedBox(width: 2.w),
                                          const Text(
                                            "Hrs",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF606060),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                          const Spacer(),
                                          const Text(
                                            "Cumulative Loading Time",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF303030),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 5.h),
                              Container(
                                height: 48.0.h(),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F9F9),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Container(
                                  margin: EdgeInsets.all(8.h),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 27.h,
                                            width: 27.w,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFDAFFF0),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: SvgPicture.asset(
                                              'assets/icons/carbontime.svg',
                                              width: 23.w,
                                              height: 23.h,
                                            ),
                                          ),
                                          SizedBox(width: 5.w),
                                          // Text(
                                          //   // shiftData?.totalShiftTime ??
                                          //   //     '0',
                                          //   style: const TextStyle(
                                          //       fontSize: 22,
                                          //       color: Color(0xFF12BB74),
                                          //       fontWeight: FontWeight.w600,
                                          //       fontFamily: 'Lato',
                                          //       height: 0),
                                          // ),
                                          StreamBuilder<String>(
                                            stream: getTimerStream(
                                                Duration(hours: 8)),
                                            builder: (context, snapshot) {
                                              if (snapshot.connectionState ==
                                                  ConnectionState.waiting) {
                                                return Text(
                                                  'Loading...',
                                                  style: const TextStyle(
                                                    fontSize: 20,
                                                    color: Color(0xFF12BB74),
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily: 'Lato',
                                                    height: 0,
                                                  ),
                                                );
                                              } else if (snapshot.hasError) {
                                                return Text(
                                                  'Error: ${snapshot.error}',
                                                  style: const TextStyle(
                                                    fontSize: 20,
                                                    color: Color(0xFF12BB74),
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily: 'Lato',
                                                    height: 0,
                                                  ),
                                                );
                                              } else {
                                                if (snapshot.data ==
                                                    '08:00:00') {
                                                  WidgetsBinding.instance
                                                      .addPostFrameCallback(
                                                          (_) {
                                                    showShiftEndedDialog();
                                                  });
                                                }
                                                return Text(
                                                  snapshot.data ?? '00:00:00',
                                                  style: const TextStyle(
                                                    fontSize: 20,
                                                    color: Color(0xFF12BB74),
                                                    fontWeight: FontWeight.w600,
                                                    fontFamily: 'Lato',
                                                    height: 0,
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                          SizedBox(width: 2.w),
                                          const Text(
                                            "/8Hrs",
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: Color(0xFF606060),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                          const Spacer(),
                                          const Text(
                                            "Act. vs Plan Hrs",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF303030),
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Lato',
                                                height: 0),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  const ShiftDropdown(),
                  SizedBox(height: 50.h),
                ],
              )
            : Container(
                decoration: const BoxDecoration(color: Colors.red),
              ));
  }
}
