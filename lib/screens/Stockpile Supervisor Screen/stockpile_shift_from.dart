import 'dart:async';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';
import 'package:geolocator/geolocator.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/feeding_task_provider.dart';
import '../../Provider/get_pre_shift_data.dart';
import '../../Provider/loading_provider.dart';
import '../../Provider/stockpile_pre_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../models/shift_predata_model.dart';
import '../../models/stockpile_shift_pre_data_Model.dart';
import '../../models/stockpile_start_shift_model.dart';
import '../../widgets/drop_down_widget.dart';
import '../../widgets/page.dart';
import '../../widgets/text_field_widget.dart';
import 'stockpile_shift_dashboard_screen.dart';
import 'stockpile_tab_screens.dart';

class StockpileShiftFrom extends ConsumerStatefulWidget {
  const StockpileShiftFrom({super.key});

  @override
  ConsumerState<StockpileShiftFrom> createState() => _StockpileShiftFromState();
}

class _StockpileShiftFromState extends ConsumerState<StockpileShiftFrom>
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
  bool areDropdownsEnabled = true;
  final FocusNode shiftFocusNode = FocusNode();

  Future<String> getStockpileShiftId() async {
    return await AppSharedPrefrence().getStockpileStartShiftId();
  }

  @override
  Widget build(BuildContext context) {
    final getStockpilePreShiftDataList =
        ref.watch(getStockpileShiftPredataProvider);
    final feedingTaskForm = ref.read(feedingTaskFormProvider);
    final isLoading = ref.watch(isLoadingProvider);

    getStockpilePreShiftDataList.when(
      data: (completeShiftData) async {
        stockpilePreShiftData = completeShiftData?.data;
        appPrint('preShiftData $stockpilePreShiftData');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    void handleSubmitShift() async {
      if (feedingTaskForm.shift == null) {
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
        return;
      }
      ref.read(isLoadingProvider.notifier).state = true;
      final api = ref.read(apiProvider);
      // String shiftId = await getStockpileShiftId();
      var response = await api.getStockpileStartShift(
        // supervisorShiftId: shiftId,
        shiftName: feedingTaskForm.shift ?? '',
        // stockpile: selectedStockpile ?? '',
        startTime: dateFormat.format(DateTime.now()).toString(),
      );
      appPrint("response $response");
      ref.read(isLoadingProvider.notifier).state = false;

      if (response == null) {
        appPrint(response);
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
      } else {
        String formattedDate = dateFormat.format(DateTime.now()).toString();
        notify(
            text: 'Shift has started successfully on $formattedDate',
            color: Colors.green,
            context: context);
        await AppSharedPrefrence.appSharedPrefrence
            .setStockpileStartShiftId(response.data?.id);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const StockpileTabScreen()),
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
                      builder: (context) => const StockpileShiftDashboard()),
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
              text1: 'Start Time:',
              text2: dateFormat.format(DateTime.now()).toString(),
            ),
            // SizedBox(height: 15),
            // Text(
            //   'Select Stockpile',
            //   style: TextStyle(
            //     color: Color(0xFF1E1E1E),
            //     fontSize: 14,
            //     fontFamily: 'Lato',
            //     fontWeight: FontWeight.w400,
            //     height: 0,
            //   ),
            // ),
            // SizedBox(height: 15),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     Row(
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       mainAxisAlignment: MainAxisAlignment.spaceAround,
            //       children: [
            //         if (stockpilePreShiftData?.stockpile != null &&
            //             stockpilePreShiftData!.stockpile!.isNotEmpty) ...[
            //           Radio<String>(
            //             value: stockpilePreShiftData?.stockpile?[0].id ?? '',
            //             groupValue: selectedStockpile,
            //             onChanged: (value) {
            //               setState(() {
            //                 selectedStockpile = value;
            //                 print('selectedWeighbridge1 $selectedStockpile');
            //               });
            //             },
            //           ),
            //           Container(
            //             margin: EdgeInsets.only(
            //               right: 75.w,
            //             ),
            //             child: Text(
            //               'Stockpile 1',
            //               style: TextStyle(
            //                 color: Color(0xFF1E1E1E),
            //                 fontSize: 16,
            //                 fontFamily: 'Lato',
            //                 fontWeight: FontWeight.w400,
            //                 height: 0,
            //               ),
            //             ),
            //           ),
            //           Radio<String>(
            //             value: stockpilePreShiftData?.stockpile?[1].id ?? '',
            //             groupValue: selectedStockpile,
            //             onChanged: (value) {
            //               setState(() {
            //                 selectedStockpile = value;
            //                 print('selectedWeighbridge2 $selectedStockpile');
            //               });
            //             },
            //           ),
            //           Container(
            //             margin: EdgeInsets.only(
            //               right: 10.w,
            //             ),
            //             child: Text(
            //               'Stockpile 2',
            //               style: TextStyle(
            //                 color: Color(0xFF1E1E1E),
            //                 fontSize: 16,
            //                 fontFamily: 'Lato',
            //                 fontWeight: FontWeight.w400,
            //                 height: 0,
            //               ),
            //             ),
            //           ),
            //         ]
            //         // Radio<String>(
            //         //   value: 'Stockpile 1',
            //         //   groupValue: selectedWeighbridge,
            //         //   onChanged: (value) {
            //         //     setState(() {
            //         //       selectedWeighbridge = value;
            //         //       print('selectedWeighbridge1 $selectedWeighbridge');
            //         //     });
            //         //   },
            //         // ),
            //         // Container(
            //         //   margin: EdgeInsets.only(
            //         //     right: 75.w,
            //         //   ),
            //         //   child: Text(
            //         //     'Stockpile 1',
            //         //     style: TextStyle(
            //         //       color: Color(0xFF1E1E1E),
            //         //       fontSize: 16,
            //         //       fontFamily: 'Lato',
            //         //       fontWeight: FontWeight.w400,
            //         //       height: 0,
            //         //     ),
            //         //   ),
            //         // ),
            //         // SizedBox(width: 100.w),
            //         // Radio<String>(
            //         //   value: 'Stockpile 2',
            //         //   groupValue: selectedWeighbridge,
            //         //   onChanged: (value) {
            //         //     setState(() {
            //         //       selectedWeighbridge = value;
            //         //       print('selectedWeighbridge2 $selectedWeighbridge');
            //         //     });
            //         //   },
            //         // ),
            //         // Container(
            //         //   margin: EdgeInsets.only(
            //         //     right: 10.w,
            //         //   ),
            //         //   child: Text(
            //         //     'Stockpile 2',
            //         //     style: TextStyle(
            //         //       color: Color(0xFF1E1E1E),
            //         //       fontSize: 16,
            //         //       fontFamily: 'Lato',
            //         //       fontWeight: FontWeight.w400,
            //         //       height: 0,
            //         //     ),
            //         //   ),
            //         // ),
            //       ],
            //     ),
            //     Row(
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       children: [
            //         if (stockpilePreShiftData?.stockpile != null &&
            //             stockpilePreShiftData!.stockpile!.isNotEmpty) ...[
            //           Radio<String>(
            //             value: stockpilePreShiftData?.stockpile?[2].id ?? '',
            //             groupValue: selectedStockpile,
            //             onChanged: (value) {
            //               setState(() {
            //                 selectedStockpile = value;
            //                 print('selectedWeighbridge2 $selectedStockpile');
            //               });
            //             },
            //           ),
            //           Container(
            //             margin: EdgeInsets.only(
            //               right: 10.w,
            //             ),
            //             child: Text(
            //               'Stockpile 3',
            //               style: TextStyle(
            //                 color: Color(0xFF1E1E1E),
            //                 fontSize: 16,
            //                 fontFamily: 'Lato',
            //                 fontWeight: FontWeight.w400,
            //                 height: 0,
            //               ),
            //             ),
            //           ),
            //         ]
            //         // Radio<String>(
            //         //   value: 'Stockpile 3',
            //         //   groupValue: selectedWeighbridge,
            //         //   onChanged: (value) {
            //         //     setState(() {
            //         //       selectedWeighbridge = value;
            //         //       print('selectedWeighbridge2 $selectedWeighbridge');
            //         //     });
            //         //   },
            //         // ),
            //         // Container(
            //         //   margin: EdgeInsets.only(
            //         //     left: 3.w,
            //         //   ),
            //         //   child: Text(
            //         //     'Stockpile 3',
            //         //     style: TextStyle(
            //         //       color: Color(0xFF1E1E1E),
            //         //       fontSize: 16,
            //         //       fontFamily: 'Lato',
            //         //       fontWeight: FontWeight.w400,
            //         //       height: 0,
            //         //     ),
            //         //   ),
            //         // ),
            //       ],
            //     ),
            //   ],
            // ),
          ]),
    );
  }
}
