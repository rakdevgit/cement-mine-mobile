import 'dart:async';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';
import 'package:geolocator/geolocator.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/feeding_task_provider.dart';
import '../../Provider/loading_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../const/resizing.dart';
import '../../models/shift_predata_model.dart';
import '../../models/stockpile_shift_pre_data_Model.dart';
import '../../widgets/drop_down_widget.dart';
import '../../widgets/page.dart';
import '../../widgets/text_field_widget.dart';
import 'processing_plant_tab_screen.dart';
import 'shift_dashboard_feeding.dart';

class PlantFeedingShiftFrom extends ConsumerStatefulWidget {
  const PlantFeedingShiftFrom({super.key});

  @override
  ConsumerState<PlantFeedingShiftFrom> createState() =>
      _PlantFeedingShiftFromState();
}

class _PlantFeedingShiftFromState extends ConsumerState<PlantFeedingShiftFrom>
    with SingleTickerProviderStateMixin {
  DateFormat dateFormat = DateFormat("h:mma, dd/MM/yyyy");
  TextEditingController machinStartController = TextEditingController();
  String? selectedOption;
  bool obsecureText = true;
  bool showTextFields = false;
  String? selectedStockpile = '';
  Position? position;
  // bool isLoading = false;
  String latitude = 'No data';
  String longitude = 'No data';
  StockpileShiftPreData? stockpilePreShiftData;
  PreShiftMetaData? preShiftData;
  bool areDropdownsEnabled = true;
  final FocusNode shiftFocusNode = FocusNode();

  Future<String> getStockpileShiftId() async {
    return await AppSharedPrefrence().getStockpileStartShiftId();
  }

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
    final feedingTaskForm = ref.read(feedingTaskFormProvider);
    final isLoading = ref.watch(isLoadingProvider);

    void handleSubmitShift() async {
      // if (feedingTaskForm.shift == null) {
      //   notify(
      //     context: context,
      //     text: 'Please fill all required fields',
      //     color: primaryColor,
      //   );
      //   return;
      // }
      // ref.read(isLoadingProvider.notifier).state = true;
      // final api = ref.read(apiProvider);
      // // String shiftId = await getStockpileShiftId();
      // var response = await api.getStockpileStartShift(
      //   // supervisorShiftId: shiftId,
      //   shiftName: feedingTaskForm.shift ?? '',
      //   // stockpile: selectedStockpile ?? '',
      //   startTime: dateFormat.format(DateTime.now()).toString(),
      // );
      // appPrint("response $response");
      // ref.read(isLoadingProvider.notifier).state = false;

      // if (response == null) {
      //   appPrint(response);
      //   notify(
      //     context: context,
      //     text: 'Please fill all required fields',
      //     color: primaryColor,
      //   );
      // } else {
      //   String formattedDate = dateFormat.format(DateTime.now()).toString();
      //   notify(
      //       text: 'Shift has started successfully on $formattedDate',
      //       color: Colors.green,
      //       context: context);
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setStockpileStartShiftId(response.data?.id);
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(
      //         builder: (context) => const ProcessingPlantTabScreen()),
      //   );
      // }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => const ProcessingPlantTabScreen()),
      );
    }

    return SafeArea(
      child: Screen(
          isLoading: isLoading,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PlantFeedingShiftDashboard()),
                );
              },
            ),
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Start Shift',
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
            const SizedBox(
              height: 15,
            ),
            DropDownWidget(
              showSearchBox: true,
              enabled: showTextFields,
              hint: 'Shift',
              options: stockpilePreShiftData?.shift,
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
            const SizedBox(
              height: 15,
            ),
            TextFieldWidget(
              text1: 'Machine start time:',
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
              height: 18,
            ),
            if (showTextFields)
              const Text(
                'Machine Location',
                style: TextStyle(
                  color: Color(0xFF303030),
                  fontSize: 17,
                  fontFamily: 'Lato',
                  fontWeight: FontWeight.w400,
                  height: 0,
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
                ],
              ),
            SizedBox(height: 100.h),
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
                  // Navigator.pushReplacement(
                  //   context,
                  //   MaterialPageRoute(
                  //       builder: (context) => const ProcessingPlantTabScreen()),
                  // );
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
