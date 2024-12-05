import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:oremetrics/const/notify.dart';

import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/get_end_shift_data_provider.dart';
import '../../Provider/go_back_provider.dart';
import '../../Provider/weighbridge_end_shift_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../api/api.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/resizing.dart';
import '../../models/weighbridge_end_shift_model.dart';
import 'weighbridge_shift_dashboard_screen.dart';

class WeighbridgeShiftDropdown extends ConsumerStatefulWidget {
  const WeighbridgeShiftDropdown({super.key});

  @override
  ConsumerState<WeighbridgeShiftDropdown> createState() =>
      _WeighbridgeShiftDropdownState();
}

class _WeighbridgeShiftDropdownState
    extends ConsumerState<WeighbridgeShiftDropdown> {
  bool isExpanded = false;
  bool showTextFields = false;
  bool isLoading = false;
  String? shiftId;
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  TextEditingController hourMeterController = TextEditingController();
  static const String BASE_URL = "https://digitalmines.in/api/v1";
  WeighbridgeShiftData? myEndDataShift;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<String> getWeighbridgeShiftId() async {
    return await AppSharedPrefrence().getWeighbridgeStartShiftId();
  }

  Future<void> init() async {
    shiftId = await getWeighbridgeShiftId();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          // ref.refresh(getEndShiftDataProvider(
          //   shiftId.toString(),
          // ));
          ref.refresh(getWeighbridgeEndShiftProvider);
        });
      }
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

  Future<void> getdownloadMaterialSupervisorReport() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/downloadWrighbridgeSupervisorReport';
    setState(() {
      isLoading = true;
    });
    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      setState(() {
        isLoading = false;
      });
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return;
    }

    // if (response.statusCode == 200) {
    final bytes = response.bodyBytes;
    final directory = await getExternalStorageDirectory();
    final downloadsDirectory = Directory('${directory?.path}/ore');
    print("downloadsDirectory $downloadsDirectory");

    if (!await downloadsDirectory.exists()) {
      await downloadsDirectory.create(recursive: true);
      print("Created downloads directory");
    } else {
      print("Downloads directory already exists");
    }

    final filePath = '${downloadsDirectory.path}/supervisor_dashboard.xlsx';
    print("downloadsDirectory $filePath");

    final file = File(filePath);
    await file.writeAsBytes(bytes);

    final result = await OpenFile.open(filePath);
    print("OpenFile result: ${result.message}");

    notify(
      context: context,
      text: 'File Downloaded',
      color: primaryColor,
    );
    // } else {
    //   throw Exception('Failed to download file');
    // }
  }

  void handleWeighbridgeEndShift() async {
    final api = ref.read(apiProvider);
    shiftId = await getWeighbridgeShiftId();
    var response = await api.endWeighbridgeShift(
      supervisorShiftId: shiftId.toString(),
      endTime: dateFormat.format(DateTime.now()).toString(),
    );
    appPrint("response $response");
    if (response == null || response.isEmpty) {
      appPrint(response);
      notify(
        context: context,
        text: 'Failed to end shift',
        color: primaryColor,
      );
      return;
    } else {
      SharedPreferences.getInstance().then((prefs) {
        // prefs.remove('materialExtractionShiftId');
        // prefs.remove('stockpileShifId');
        // prefs.remove('weighbridgeShiftId');
        prefs.remove('latLong');
        // prefs.remove('materialExtractionRole');
        prefs.remove('weighbridgeRole');
        // prefs.remove('stockpileRole');
      });

      setState(() {
        showTextFields = true;
      });
      ref.refresh(getWeighbridgeEndShiftProvider);

      getdownloadMaterialSupervisorReport();
      // Navigator.of(context).pop();
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const WeighbridgeShiftDashboard(
                    isLogedIn: true,
                  )));
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getEndWeighbridgeShift = ref.watch(getWeighbridgeEndShiftProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    getEndWeighbridgeShift.when(
      data: (endDataShift) async {
        myEndDataShift = endDataShift?.data;
        print('&&&&&&&&&&&&&&&&& $myEndDataShift');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () => goBackHandler.handleGoBack(context),
      child: SafeArea(
        child: Column(
          children: [
            GestureDetector(
              onTap: () => setState(() {
                isExpanded = !isExpanded;
              }),
              child: Container(
                padding: const EdgeInsets.only(left: 7.0, right: 5.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC000),
                  borderRadius: !isExpanded
                      ? const BorderRadius.all(Radius.circular(10))
                      : const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10)),
                ),
                child: SizedBox(
                  width: 362.0.w(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(5),
                        child: Text(
                          myEndDataShift?.shiftName ?? 'End the Shift',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            height: 0,
                          ),
                        ),
                      ),
                      IconButton(
                          onPressed: () {
                            setState(() {
                              isExpanded = !isExpanded;
                            });
                          },
                          icon: isExpanded
                              ? Icon(
                                  Icons.arrow_drop_up_outlined,
                                  size: 33.h,
                                )
                              : Icon(
                                  Icons.arrow_drop_down_outlined,
                                  size: 33.h,
                                )),
                    ],
                  ),
                ),
              ),
            ),
            isExpanded
                ? Container(
                    height: 190.0.h(),
                    padding:
                        const EdgeInsets.only(left: 7.0, right: 5.0, top: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      border: Border.all(
                        color: const Color(0xFFD9D9D9),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          // width: 350,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: const EdgeInsets.all(10),
                                child: const Text(
                                  "START TIME",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Lato',
                                    fontWeight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                              if (showTextFields == true || shiftId == '')
                                Container(
                                  margin: EdgeInsets.only(
                                    right: 85.w,
                                  ),
                                  child: const Text(
                                    "END TIME",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'Lato',
                                      fontWeight: FontWeight.w500,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(5.h),
                                child: Row(
                                  children: [
                                    const Icon(Icons.access_time,
                                        size: 20, color: Colors.black),
                                    const SizedBox(width: 8),
                                    Text(
                                      _extractTime(
                                          myEndDataShift?.startTime ?? '0'),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Lato',
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        height: 0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (showTextFields == true || shiftId == '')
                              Expanded(
                                child: Row(
                                  children: [
                                    const Icon(Icons.access_time,
                                        size: 20, color: Colors.black),
                                    const SizedBox(width: 8),
                                    Text(
                                      _extractTime(
                                          myEndDataShift?.endTime ?? '0'),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Lato',
                                        fontWeight: FontWeight.w500,
                                        height: 0,
                                        color: Color(0xFFA95B00),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                        const Divider(),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Center(
                            child: SizedBox(
                              width: 210.w,
                              height: 35.h,
                              child: Builder(builder: (context) {
                                return InkWell(
                                  onTap: () async {
                                    Scaffold.of(context).build(context);
                                    showTextFields || shiftId == ''
                                        ? getdownloadMaterialSupervisorReport()
                                        : showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Dialog(
                                                    backgroundColor:
                                                        const Color.fromARGB(
                                                            255, 18, 19, 21),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.w),
                                                    ),
                                                    child: Container(
                                                      width: 340.0.w(),
                                                      height: 270.0.h(),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.w),
                                                      ),
                                                      child: Align(
                                                        alignment:
                                                            Alignment.topCenter,
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  vertical:
                                                                      30.0.h()),
                                                          child: Column(
                                                            children: [
                                                              SvgPicture.asset(
                                                                'assets/icons/alert.svg',
                                                                width: 48.0.w(),
                                                                height:
                                                                    48.0.h(),
                                                              ),
                                                              const SizedBox(
                                                                height: 20,
                                                              ),
                                                              const Text(
                                                                'Are you sure you want to End Shift?',
                                                                style:
                                                                    TextStyle(
                                                                  color: Color(
                                                                      0xFF303030),
                                                                  fontSize: 16,
                                                                  fontFamily:
                                                                      'Lato',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  height: 0,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height:
                                                                    55.0.h(),
                                                              ),
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceEvenly,
                                                                children: [
                                                                  Container(
                                                                    width: 120.0
                                                                        .w(),
                                                                    height: 40.0
                                                                        .h(),
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.w),
                                                                      color: const Color(
                                                                          0xFFFFC000),
                                                                    ),
                                                                    child:
                                                                        InkWell(
                                                                      onTap: Navigator.of(
                                                                              context)
                                                                          .pop,
                                                                      child:
                                                                          const Text(
                                                                        'No',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Color(0xFF303030),
                                                                          fontSize:
                                                                              14,
                                                                          fontFamily:
                                                                              'Lato',
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          height:
                                                                              0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  InkWell(
                                                                    onTap:
                                                                        () async {
                                                                      handleWeighbridgeEndShift();
                                                                    },
                                                                    child:
                                                                        const Text(
                                                                      'End Shift',
                                                                      style:
                                                                          TextStyle(
                                                                        color: Color(
                                                                            0xFF303030),
                                                                        fontSize:
                                                                            14,
                                                                        fontFamily:
                                                                            'Lato',
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        height:
                                                                            0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: const Color(0xFFFFC000),
                                          width: 2),
                                      borderRadius: BorderRadius.circular(5),
                                      color: Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        showTextFields || shiftId == ''
                                            ? 'Download Report'
                                            : 'Stop',
                                        style: const TextStyle(
                                            color: Colors.black),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(),
            const SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    );
  }
}
