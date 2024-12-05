import 'dart:async';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/feeding_task_provider.dart';
import '../../Provider/get_pre_shift_data.dart';
import '../../Provider/loading_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../models/shift_predata_model.dart';
import '../../widgets/drop_down_widget.dart';
import '../../widgets/page.dart';
import '../../widgets/text_field_widget.dart';
import '../tab_screen.dart';
import 'shift_dashboard_screen.dart';
import '../../const/resizing.dart';

class ShiftFrom extends ConsumerStatefulWidget {
  final bool? isRestartShift;
  const ShiftFrom({super.key, this.isRestartShift});

  @override
  ConsumerState<ShiftFrom> createState() => _ShiftFromState();
}

class _ShiftFromState extends ConsumerState<ShiftFrom>
    with SingleTickerProviderStateMixin {
  DateFormat dateFormat = DateFormat("h:mma, dd/MM/yyyy");
  TextEditingController machinStartController = TextEditingController();
  TextEditingController shiftChangeController = TextEditingController();
  String? selectedOption;
  bool obsecureText = true;
  bool showTextFields = false;
  Position? position;
  // bool isLoading = false;
  String latitude = 'No data';
  String longitude = 'No data';
  PreShiftMetaData? preShiftData;
  bool areDropdownsEnabled = true;
  final FocusNode shiftFocusNode = FocusNode();

  @override
  void dispose() {
    shiftFocusNode.dispose();
    machinStartController.dispose();
    super.dispose();
  }

  // @override
  // void initState() {
  //   super.initState();
  //   init();
  //   printLatLong();
  // }

  // Future<void> init() async {
  //   try {
  //     await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
  //     print('LatLong stored successfully');
  //   } catch (e) {
  //     print('Error storing LatLong: $e');
  //   }
  // }

  Future<String> getShiftId() async {
    return await AppSharedPrefrence().getMaterialExtractionShiftId();
  }

  // // Method to retrieve and print latLong value
  // Future<void> printLatLong() async {
  //   String? latLong = await get();
  //   print('Retrieved latLong: $latLong');
  // }

  // // Simulating the get method that fetches latLong from shared preferences
  // Future<String?> get() async {
  //   return await AppSharedPrefrence().getLatLong();
  // }

  Future<void> getLocation() async {
    ref.read(isLoadingProvider.notifier).state = true;
    // Position position = await _determinePosition();
    // setState(() {
    //   latitude = position.latitude.toString();
    //   longitude = position.longitude.toString();
    //   showTextFields = true;
    // });
    // ref.read(isLoadingProvider.notifier).state = false;

    try {
      Position position = await _determinePosition();
      setState(() {
        latitude = position.latitude.toString();
        longitude = position.longitude.toString();
        showTextFields = true;
      });
    } catch (e) {
      notify(
        context: context,
        text: e.toString(),
        color: primaryColor,
      );
    } finally {
      ref.read(isLoadingProvider.notifier).state = false;
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Prompt the user to enable location services
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text('Location services are disabled. Please enable them.'),
      //     backgroundColor: Colors.red,
      //   ),
      // );

      notify(
        context: context,
        text: 'Location services are disabled. Please enable them.',
        color: primaryColor,
      );
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // if (position != null) {
    //   latitude = position!.latitude.toString();
    //   longitude = position!.longitude.toString();
    // }

    return await Geolocator.getCurrentPosition();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getPreShiftDataList = ref.watch(getAllPreShiftDataProvider);
    final feedingTaskForm = ref.read(feedingTaskFormProvider);
    final isLoading = ref.watch(isLoadingProvider);

    getPreShiftDataList.when(
      data: (completeShiftData) async {
        preShiftData = completeShiftData?.data;
        appPrint('preShiftData $preShiftData');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    void handleSubmitShift() async {
      if (machinStartController.text.isEmpty ||
          machinStartController.text == null) {
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
        return;
      }
      if (feedingTaskForm.pitId == null ||
          feedingTaskForm.shift == null ||
          feedingTaskForm.section == null ||
          feedingTaskForm.loadingUnitData == null) {
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
        return;
      }
      ref.read(isLoadingProvider.notifier).state = true;

      final api = ref.read(apiProvider);
      String shiftId = await getShiftId();
      print('shiftId  $shiftId');
      var response = await api.updateShift(
          supervisorShiftId: shiftId,
          pitId: feedingTaskForm.pitId?.id ?? '',
          shiftName: feedingTaskForm.shift ?? '',
          section: feedingTaskForm.section ?? '',
          loadingUnit: feedingTaskForm.loadingUnitData?.id ?? '',
          machineStartTime: dateFormat.format(DateTime.now()).toString(),
          loadingLat: latitude,
          loadingLong: longitude,
          hourMeterStart: machinStartController.text,
          whyRestart: shiftChangeController.text);
      appPrint("response $response");
      ref.read(isLoadingProvider.notifier).state = false;

      if (response == null) {
        appPrint(response);
        notify(
          context: context,
          text: 'Failed to start shift',
          color: primaryColor,
        );
      } else {
        if (widget.isRestartShift == true) {
          notify(
            context: context,
            text: 'Shift has restarted successfully',
            color: primaryColor,
          );
        } else {
          notify(
            context: context,
            text: 'Shift started successfully',
            color: primaryColor,
          );
        }

        // SharedPreferences.getInstance().then((prefs) {
        //   prefs.remove('latLong');
        // });

        // setState(() {
        //   // showTextFields = false;
        //   machinStartController.clear();
        // });

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const TabsScreen()),
        );
      }
    }

    return SafeArea(
      child: Screen(
          isLoading: isLoading,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            // leading: null,
            leading: widget.isRestartShift == true
                ? IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const TabsScreen()),
                      );
                    },
                  )
                : null,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Shift & Machine Details',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Lato',
                  ),
                ),
              ],
            ),
          ),
          children: [
            Text("Please enter the following details"),
            const SizedBox(
              height: 15,
            ),
            DropDownWidget(
              enabled: showTextFields,
              showSearchBox: true,
              hint: 'Shift',
              options: preShiftData?.shift,
              selectedItem: feedingTaskForm.shift,
              itemAsString: (shift) {
                if (shift is String) {
                  return shift;
                }
                return shift.shiftName ?? '';
              },
              onChanged: (value) {
                // Update feedingTaskForm.shift with the selected value
                // ref
                //     .read(
                //       feedingTaskFormProvider.notifier,
                //     )
                //     .setShift(value);

                // Ensure feedingTaskForm.shift is updated
                setState(() {
                  feedingTaskForm.shift = value;
                });
                print(
                    'Updated feedingTaskForm.shift: ${feedingTaskForm.shift}');
              },
            ),
            if (widget.isRestartShift == true)
              const SizedBox(
                height: 15,
              ),
            if (widget.isRestartShift == true)
              Container(
                width: 323.w,
                child: TextField(
                  keyboardType: TextInputType.text,
                  enabled: showTextFields,
                  // focusNode: shiftFocusNode,
                  onChanged: (value) {
                    setState(() {
                      shiftChangeController.text = value;
                    });
                  },
                  controller: shiftChangeController,
                  decoration: InputDecoration(
                    filled: true,
                    isDense: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Reason For Shift Restart:',
                  ),
                ),
              ),
            const SizedBox(
              height: 15,
            ),
            DropDownWidget(
              enabled: showTextFields,
              hint: "Pit ID",
              showSearchBox: true,
              selectedItem: feedingTaskForm.pitId?.pitName, // Change to pitName
              options: preShiftData?.pit,
              itemAsString: (pitId) {
                if (pitId is String) {
                  return pitId;
                }
                // Assuming pitId has an id and pitName property
                print('Selected Pit ID: ${pitId.id}');
                return pitId.pitName ?? '';
              },
              onChanged: (value) {
                // Update feedingTaskForm.pitId with the selected value
                // ref
                //     .read(
                //       feedingTaskFormProvider.notifier,
                //     )
                //     .setPitData(value);

                // Ensure feedingTaskForm.pitId is updated
                setState(() {
                  feedingTaskForm.pitId = value;
                });
                print(
                    'Updated feedingTaskForm.pitId: ${feedingTaskForm.pitId?.pitName}'); // Change to pitName
              },
            ),
            const SizedBox(
              height: 15,
            ),
            DropDownWidget(
              enabled: showTextFields,
              showSearchBox: true,
              hint: 'Section',
              selectedItem: feedingTaskForm.section,
              options: preShiftData?.section,
              itemAsString: (section) {
                if (section is String) {
                  return section;
                }
                return section.unitId ?? '';
              },
              onChanged: (value) {
                // Update feedingTaskForm.section with the selected value
                // ref
                //     .read(
                //       feedingTaskFormProvider.notifier,
                //     )
                //     .setSection(value);

                // Ensure feedingTaskForm.section is updated
                setState(() {
                  feedingTaskForm.section = value;
                });
                print(
                    'Updated feedingTaskForm.section: ${feedingTaskForm.section}');
              },
            ),

            const SizedBox(
              height: 15,
            ),

            TextFieldWidget(
              text1: 'Machine Start Time:',
              text2: dateFormat.format(DateTime.now()).toString(),
            ),

            const SizedBox(
              height: 15,
            ),

            DropDownWidget(
              enabled: showTextFields,
              hint: "Loading Unit ID",
              showSearchBox: true,
              selectedItem: feedingTaskForm.loadingUnitData?.unitId,
              options: preShiftData?.loadingUnit,
              itemAsString: (loading) {
                if (loading is String) {
                  return loading;
                }
                return loading.unitId ?? '';
              },
              onChanged: (value) {
                // Update feedingTaskForm.loadingUnitData with the selected value
                // ref
                //     .read(
                //       feedingTaskFormProvider.notifier,
                //     )
                //     .setLoading(value);
                shiftFocusNode.requestFocus();

                // Ensure feedingTaskForm.loadingUnitData is updated

                setState(() {
                  feedingTaskForm.loadingUnitData = value;
                });
                print(
                    'Updated feedingTaskForm.loadingUnitData: ${feedingTaskForm.loadingUnitData?.unitId}');
              },
            ),

            // DropDownWidget(
            //     hint: "Loading Unit ID",
            //     showSearchBox: true,
            //     selectedItem: feedingTaskForm.loadingUnitData?.unitId,
            //     options: preShiftData?.loadingUnit,
            //     itemAsString: (loading) {
            //       if (loading is String) {
            //         return loading;
            //       }
            //       return loading.unitId ?? '';
            //     },
            //     onChanged: (value) {
            //       ref
            //           .read(
            //             feedingTaskFormProvider.notifier,
            //           )
            //           .setLoading(value);
            //     }),

            const SizedBox(
              height: 15,
            ),

            Container(
              width: 323.w,
              child: TextField(
                keyboardType: TextInputType.number,
                enabled: showTextFields,
                focusNode: shiftFocusNode,
                onChanged: (value) {
                  setState(() {
                    machinStartController.text = value;
                  });
                },
                controller: machinStartController,
                // keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  filled: true,
                  isDense: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: 'Hour Metre Reading:',
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            if (showTextFields)
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 4),
                          child: const Text(
                            'Latitude 1',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Lato',
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 155.w,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Text(
                            latitude,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Lato',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(left: 5),
                          child: const Text(
                            'Longitude 1',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Lato',
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 155.w,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Text(
                            longitude,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Lato',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            SizedBox(height: 50.h),
            if (showTextFields == false)
              Center(
                child: Text(
                  "Press Trace location, to locate machine on field",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12.0.sp(),
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Lato',
                  ),
                ),
              ),
            Container(
              margin: EdgeInsets.only(top: 20.h),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                ),
                onPressed: () async {
                  showTextFields ? handleSubmitShift() : getLocation();
                },
                child: Text(
                  showTextFields ? 'Continue' : 'Trace Machine Location',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Lato',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                ),
              ),
            ),
          ]),
    );
  }
}
