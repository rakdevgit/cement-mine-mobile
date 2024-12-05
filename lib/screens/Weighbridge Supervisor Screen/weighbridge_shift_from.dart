import 'dart:async';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';
import 'package:geolocator/geolocator.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/feeding_task_provider.dart';
import '../../Provider/get_pre_shift_data.dart';
import '../../Provider/get_weighbridge_pre_shift_provider.dart';
import '../../Provider/loading_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../main.dart';
import '../../models/shift_predata_model.dart';
import '../../models/weighbridge_shift_pre_data_model.dart';
import '../../widgets/drop_down_widget.dart';
import '../../widgets/page.dart';
import '../../widgets/text_field_widget.dart';
import '../ShiftScreens/shift_dashboard_screen.dart';
import 'weighbridge_shift_dashboard_screen.dart';
import 'weighbridge_tab_screen.dart';

class WeighbridgeShiftFrom extends ConsumerStatefulWidget {
  const WeighbridgeShiftFrom({super.key});

  @override
  ConsumerState<WeighbridgeShiftFrom> createState() =>
      _WeighbridgeShiftFromState();
}

class _WeighbridgeShiftFromState extends ConsumerState<WeighbridgeShiftFrom>
    with SingleTickerProviderStateMixin {
  DateFormat dateFormat = DateFormat("h:mma, dd/MM/yyyy");
  TextEditingController machinStartController = TextEditingController();
  String? selectedOption;
  bool obsecureText = true;
  bool showTextFields = false;
  String? selectedWeighbridge = '';
  Position? position;
  bool isLoading = false;
  WeighbridgeShiftPreData? preShiftDataList;
  bool areDropdownsEnabled = true;

  Future<String> getWeighbridgeShiftId() async {
    return await AppSharedPrefrence().getWeighbridgeStartShiftId();
  }

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  void dispose() {
    super.dispose();
    machinStartController.dispose();
  }

  Future<void> init() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          ref.refresh(getWeighbridgeShiftPredataProvider);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final getWeighbridgePreShiftDataList =
        ref.watch(getWeighbridgeShiftPredataProvider);
    final feedingTaskForm = ref.read(feedingTaskFormProvider);
    final isLoading = ref.watch(isLoadingProvider);

    getWeighbridgePreShiftDataList.when(
      data: (completeShiftData) async {
        preShiftDataList = completeShiftData?.data;
        appPrint('preShiftDataList $preShiftDataList');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    void handleSubmitShift() async {
      if (feedingTaskForm.shift == null || selectedWeighbridge == '') {
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
        return;
      }
      ref.read(isLoadingProvider.notifier).state = true;

      final api = ref.read(apiProvider);
      // String shiftId = await getWeighbridgeShiftId();
      var response = await api.getWeighbridgeStartShift(
        // supervisorShiftId: shiftId,
        shiftName: feedingTaskForm.shift ?? '',
        weighbridge: selectedWeighbridge ?? '',
        startTime: dateFormat.format(DateTime.now()).toString(),
      );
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
        notify(
          context: context,
          text: 'Shift started successfully',
          color: primaryColor,
        );
        await AppSharedPrefrence.appSharedPrefrence
            .setWeighbridgeStartShiftId(response.data?.id);
        String formattedDate = dateFormat.format(DateTime.now()).toString();
        notify(
            text: 'Shift has started successfully on $formattedDate',
            color: Colors.green,
            context: context);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WeighbridgeTabScreen()),
        );
      }
    }

    return SafeArea(
      child: Screen(
          isLoading: isLoading,
          floatingActionButton: SizedBox(
            width: 320.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                disabledBackgroundColor: Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: handleSubmitShift,
              child: const Text(
                'Continue',
                style: TextStyle(
                  color: Color(0xFF1E1E1E),
                  fontSize: 18,
                  fontFamily: 'Lato',
                  fontWeight: FontWeight.w500,
                  height: 0,
                ),
              ),
            ),
          ),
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
                      builder: (context) => const WeighbridgeShiftDashboard()),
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
              hint: 'Shift',
              options: preShiftDataList?.shift,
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
              text1: 'Start Time:',
              text2: dateFormat.format(DateTime.now()).toString(),
            ),
            SizedBox(height: 15),

            Text(
              'Select weighbridge',
              style: TextStyle(
                color: Color(0xFF1E1E1E),
                fontSize: 14,
                fontFamily: 'Lato',
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            ),
            SizedBox(height: 15),
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.center,
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     Radio<String>(
            //       value: preShiftDataList?.weighbridge
            //               ?.map((e) => e.weighbridgeName)
            //               .toString() ??
            //           '',
            //       groupValue: selectedWeighbridge,
            //       onChanged: (value) {
            //         setState(() {
            //           selectedWeighbridge = value;
            //           print('selectedWeighbridge1 $selectedWeighbridge');
            //         });
            //       },
            //     ),
            //     Text(
            //       'Weighbridge 1',
            //       style: TextStyle(
            //         color: Color(0xFF1E1E1E),
            //         fontSize: 16,
            //         fontFamily: 'Lato',
            //         fontWeight: FontWeight.w400,
            //         height: 0,
            //       ),
            //     ),
            //     SizedBox(width: 30.w),
            //     Radio<String>(
            //       value: 'Weighbridge 2',
            //       groupValue: selectedWeighbridge,
            //       onChanged: (value) {
            //         setState(() {
            //           selectedWeighbridge = value;
            //           print('selectedWeighbridge2 $selectedWeighbridge');
            //         });
            //       },
            //     ),
            //     Text(
            //       'Weighbridge 2',
            //       style: TextStyle(
            //         color: Color(0xFF1E1E1E),
            //         fontSize: 16,
            //         fontFamily: 'Lato',
            //         fontWeight: FontWeight.w400,
            //         height: 0,
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (preShiftDataList?.weighbridge != null &&
                    preShiftDataList!.weighbridge!.isNotEmpty) ...[
                  Radio<String>(
                    value: preShiftDataList?.weighbridge?[0].id ?? '',
                    groupValue: selectedWeighbridge,
                    onChanged: (value) {
                      setState(() {
                        selectedWeighbridge = value;
                        print('selectedWeighbridge1 $selectedWeighbridge');
                      });
                    },
                  ),
                  Text(
                    preShiftDataList?.weighbridge?[0].weighbridgeName
                            .toString() ??
                        '',
                    style: TextStyle(
                      color: Color(0xFF1E1E1E),
                      fontSize: 16,
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Radio<String>(
                    value: preShiftDataList?.weighbridge?[1].id ?? '',
                    groupValue: selectedWeighbridge,
                    onChanged: (value) {
                      setState(() {
                        selectedWeighbridge = value;
                        print('selectedWeighbridge2 $selectedWeighbridge');
                      });
                    },
                  ),
                  Text(
                    preShiftDataList?.weighbridge?[1].weighbridgeName
                            .toString() ??
                        '',
                    style: TextStyle(
                      color: Color(0xFF1E1E1E),
                      fontSize: 16,
                      fontFamily: 'Lato',
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                ],
              ],
            )

            // Container(
            //   margin: EdgeInsets.only(top: 20.h),
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: primaryColor,
            //       disabledBackgroundColor: Colors.grey,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(10),
            //       ),
            //       padding:
            //           const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            //     ),
            //     onPressed: () async {
            //       null;
            //     },
            //     child: Text(
            //       showTextFields ? 'Continue' : 'Trace Location',
            //       style: const TextStyle(
            //         color: Colors.black,
            //         fontSize: 18,
            //         fontFamily: 'Lato',
            //         fontWeight: FontWeight.w500,
            //         height: 0,
            //       ),
            //     ),
            //   ),
            // ),
          ]),
    );
  }
}
