import 'dart:convert';
import 'dart:io';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:oremetrics/const/notify.dart';

import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Provider/api_provider.dart';
import '../Provider/get_end_shift_data_provider.dart';
import '../Provider/loading_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../api/api.dart';
import '../const/appPrint.dart';
import '../const/constant.dart';
import '../const/resizing.dart';

import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

import '../models/get_shift_data_Model.dart';
import '../screens/ShiftScreens/shift_dashboard_screen.dart';
import '../screens/ShiftScreens/shift_from.dart';

class ShiftDropdown extends ConsumerStatefulWidget {
  const ShiftDropdown({super.key});

  @override
  ConsumerState<ShiftDropdown> createState() => _ShiftDropdownState();
}

class _ShiftDropdownState extends ConsumerState<ShiftDropdown> {
  bool isExpanded = false;
  bool showTextFields = false;
  bool showDownloadDropdown = true;
  // bool isLoading = false;
  String? shiftId;
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  TextEditingController hourMeterController = TextEditingController();
  static const String BASE_URL = "https://digitalmines.in/api/v1";
  GetShiftDataModel? myEndDataShift;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<String> getShiftId() async {
    return await AppSharedPrefrence().getMaterialExtractionShiftId();
  }

  Future<void> init() async {
    // Await the getShiftId() function
    shiftId = await getShiftId();
    if (mounted) {
      setState(() {
        ref.refresh(getEndShiftDataProvider(
          shiftId.toString(),
        ));
      });
    }
    // WidgetsBinding.instance.addPostFrameCallback((_) {});
  }

  String _extractTime(String dateTimeString) {
    if (dateTimeString.isEmpty) {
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

  Future<void> handleEnd() async {
    handleEndShift();
  }

  Future<void> getdownloadMaterialSupervisorReport() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/downloadMaterialSupervisorReport';
    ref.read(isLoadingProvider.notifier).state = true;

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      ref.read(isLoadingProvider.notifier).state = false;

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return;
    } finally {
      ref.read(isLoadingProvider.notifier).state = false;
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

  void handleEndShift() async {
    if (hourMeterController.text.isEmpty) {
      notify(
        context: context,
        text: 'Please fill all required fields',
        color: primaryColor,
      );
      return;
    }
    ref.read(isLoadingProvider.notifier).state = true;

    final api = ref.read(apiProvider);
    shiftId = await getShiftId();
    var response = await api.endShift(
        supervisorShiftId: shiftId.toString(),
        MachineEndTime: dateFormat.format(DateTime.now()).toString(),
        shiftEndTime: dateFormat.format(DateTime.now()).toString(),
        hourMeterEnd: hourMeterController.text);
    appPrint("response $response");
    ref.read(isLoadingProvider.notifier).state = false;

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
        prefs.remove('materialExtractionRole');
        prefs.remove('latLong');
        prefs.remove('startTimmer');
      });
      setState(() {
        showTextFields = true;
        showDownloadDropdown = false;
      });
      ref.refresh(getEndShiftDataProvider(
        shiftId.toString(),
      ));
      getdownloadMaterialSupervisorReport();
      // Navigator.of(context).pop();
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const ShiftDashboard(
                    isLogedIn: true,
                  )));
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getEndShiftData = ref.watch(getEndShiftDataProvider(
      shiftId ?? '',
    ));
    final isLoading = ref.watch(isLoadingProvider);

    getEndShiftData.when(
      data: (endDataShift) async {
        myEndDataShift = endDataShift;
        print('&&&&&&&&&&&&&&&&& $myEndDataShift');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    return Column(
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
                    margin: const EdgeInsets.all(9),
                    child: Text(
                      myEndDataShift?.data?.shiftName ?? 'End the Shift',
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
                height: 300.0.h(),
                padding: const EdgeInsets.only(left: 7.0, right: 5.0, top: 2),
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
                            margin: const EdgeInsets.all(8),
                            child: const Text(
                              "SHIFT STARTED AT",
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
                                "SHIFT ENDED AT",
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
                                      myEndDataShift?.data?.shiftStartTime ??
                                          '0'),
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
                                      myEndDataShift?.data?.shiftEndTime ??
                                          '0'),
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.all(5.h),
                            child: Row(
                              children: [
                                const Icon(Icons.speed,
                                    size: 20, color: Colors.black),
                                const SizedBox(width: 8),
                                Text(
                                  myEndDataShift?.data?.hourMeterStart ?? '0',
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
                            child: Container(
                              margin: EdgeInsets.only(
                                right: 94.w,
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.speed,
                                      size: 20, color: Colors.black),
                                  const SizedBox(width: 8),
                                  Text(
                                    myEndDataShift?.data?.hourMeterEnd ?? '0',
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
                          ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.all(5.h),
                            child: Row(
                              children: [
                                const Icon(Icons.location_on,
                                    size: 20, color: Colors.black),
                                const SizedBox(width: 8),
                                SizedBox(
                                  width: 85,
                                  child: Text(
                                    '${myEndDataShift?.data?.loadingLat ?? '0'}, ${myEndDataShift?.data?.loadingLong ?? '0'}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'Lato',
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                      height: 0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (showTextFields == true || shiftId == '')
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(
                                right: 53.w,
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      size: 20, color: Colors.black),
                                  const SizedBox(width: 8),
                                  SizedBox(
                                    width: 85,
                                    child: Text(
                                      '${myEndDataShift?.data?.loadingLat ?? '0'}, ${myEndDataShift?.data?.loadingLong ?? '0'}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Lato',
                                        fontWeight: FontWeight.w500,
                                        height: 0,
                                        color: Color(0xFFA95B00),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                              color: Color(0xFFFFC000),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          margin: const EdgeInsets.only(top: 10),
                          child: Center(
                            child: SizedBox(
                              width: 130.w,
                              height: 35.h,
                              child: InkWell(
                                onTap: () async {
                                  showTextFields || shiftId == ''
                                      ? handleEnd()
                                      : showModalBottomSheet(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return SingleChildScrollView(
                                              child: SizedBox(
                                                height: 700.0.h(),
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.of(context)
                                                          .viewInsets,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        margin: EdgeInsets.only(
                                                          top: 10.h,
                                                          left: 20.w,
                                                          right: 12.w,
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            const Text(
                                                              'End Shift',
                                                              style: TextStyle(
                                                                  fontSize: 22,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontFamily:
                                                                      'Lato',
                                                                  height: 0),
                                                            ),
                                                            IconButton(
                                                              icon: const Icon(
                                                                Icons.close,
                                                                size: 22,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                              onPressed: () {
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                      SizedBox(
                                                        height: 200.0.h(),
                                                        child: Container(
                                                          margin:
                                                              EdgeInsets.all(
                                                                  10.h),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: const Color(
                                                                0xFFEEEEEE),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                margin:
                                                                    EdgeInsets
                                                                        .all(12
                                                                            .h),
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      myEndDataShift
                                                                              ?.data
                                                                              ?.shiftName ??
                                                                          '',
                                                                      style: const TextStyle(
                                                                          fontSize:
                                                                              17,
                                                                          color: Colors
                                                                              .black,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          fontFamily:
                                                                              'Lato',
                                                                          height:
                                                                              2),
                                                                    ),
                                                                    const Text(
                                                                      'Unit 1',
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              17,
                                                                          color: Colors
                                                                              .black,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          fontFamily:
                                                                              'Lato',
                                                                          height:
                                                                              0),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              // const SizedBox(
                                                              //     height: 10),
                                                              Container(
                                                                margin:
                                                                    EdgeInsets
                                                                        .only(
                                                                  left: 7.w,
                                                                  right: 15.w,
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        const Icon(
                                                                            Icons.access_time),
                                                                        const SizedBox(
                                                                            width:
                                                                                5),
                                                                        Text(
                                                                          _extractTime(myEndDataShift?.data?.shiftStartTime ??
                                                                              '0'),
                                                                          style: const TextStyle(
                                                                              fontSize: 14,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontFamily: 'Lato',
                                                                              height: 0),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        const Icon(
                                                                            Icons.speed),
                                                                        const SizedBox(
                                                                            width:
                                                                                5),
                                                                        Text(
                                                                          myEndDataShift?.data?.hourMeterStart ??
                                                                              '',
                                                                          style: const TextStyle(
                                                                              fontSize: 14,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontFamily: 'Lato',
                                                                              height: 0),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 10.h),
                                                              Container(
                                                                margin:
                                                                    EdgeInsets
                                                                        .only(
                                                                  left: 7.w,
                                                                  right: 15.w,
                                                                ),
                                                                child: Row(
                                                                  children: [
                                                                    const Icon(Icons
                                                                        .location_on),
                                                                    const SizedBox(
                                                                        width:
                                                                            5),
                                                                    Text(
                                                                      '${myEndDataShift?.data?.loadingLat ?? '0'}, ${myEndDataShift?.data?.loadingLong ?? '0'}',
                                                                      style: const TextStyle(
                                                                          fontSize:
                                                                              14,
                                                                          color: Colors
                                                                              .black,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          fontFamily:
                                                                              'Lato',
                                                                          height:
                                                                              0),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),

                                                      // SizedBox(height: 20),
                                                      Container(
                                                        height: 45.h,
                                                        margin: const EdgeInsets
                                                            .all(15),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          border: Border.all(
                                                              color:
                                                                  Colors.white,
                                                              width: 1),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: TextField(
                                                          controller:
                                                              hourMeterController,
                                                          decoration:
                                                              InputDecoration(
                                                            labelText:
                                                                'Hour Metre Reading:',
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                        ),
                                                      ),

                                                      Center(
                                                        child: Container(
                                                          width: 335.w,
                                                          margin:
                                                              EdgeInsets.only(
                                                                  top: 20.h),
                                                          child: ElevatedButton(
                                                            style:
                                                                ElevatedButton
                                                                    .styleFrom(
                                                              backgroundColor:
                                                                  primaryColor,
                                                              disabledBackgroundColor:
                                                                  Colors.grey,
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                              ),
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          15,
                                                                      horizontal:
                                                                          10),
                                                            ),
                                                            onPressed:
                                                                () async {
                                                              // handleEndShift();
                                                              handleEnd();
                                                            },
                                                            child: const Text(
                                                              'End Shift',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 18,
                                                                fontFamily:
                                                                    'Lato',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                height: 0,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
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
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontFamily: 'Lato',
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: Center(
                            child: SizedBox(
                              width: 130.w,
                              height: 35.h,
                              child: InkWell(
                                onTap: () async {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Dialog(
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 18, 19, 21),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.w),
                                            ),
                                            child: Container(
                                              width: 340.0.w(),
                                              height: 270.0.h(),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10.w),
                                              ),
                                              child: Align(
                                                alignment: Alignment.topCenter,
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 30.0.h()),
                                                  child: Column(
                                                    children: [
                                                      SvgPicture.asset(
                                                        'assets/icons/alert.svg',
                                                        width: 48.0.w(),
                                                        height: 48.0.h(),
                                                      ),
                                                      const SizedBox(
                                                        height: 20,
                                                      ),
                                                      const Text(
                                                        'Do You Want To Restart The Shift?',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF303030),
                                                          fontSize: 16,
                                                          fontFamily: 'Lato',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          height: 0,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 55.0.h(),
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          Container(
                                                            width: 120.0.w(),
                                                            height: 40.0.h(),
                                                            alignment: Alignment
                                                                .center,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.w),
                                                              color: const Color(
                                                                  0xFFFFC000),
                                                            ),
                                                            child: InkWell(
                                                              onTap: Navigator.of(
                                                                      context)
                                                                  .pop,
                                                              child: const Text(
                                                                'No',
                                                                style:
                                                                    TextStyle(
                                                                  color: Color(
                                                                      0xFF303030),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Lato',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  height: 0,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          InkWell(
                                                            onTap: () {
                                                              Navigator
                                                                  .pushReplacement(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) =>
                                                                      const ShiftFrom(
                                                                          isRestartShift:
                                                                              true),
                                                                ),
                                                              );
                                                            },
                                                            child: const Text(
                                                              'Restart Shift',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF303030),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Lato',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                height: 0,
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
                                  child: const Center(
                                    child: Text(
                                      'Restart Shift',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            : Container(),
        const SizedBox(
          height: 10,
        )
      ],
    );
  }
}
