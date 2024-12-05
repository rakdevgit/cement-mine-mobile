import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';

import '../../Provider/get_all_dumpers_list_provider.dart';
import '../../Provider/get_trip_by_supervisor_provider.dart';
import '../../Provider/get_trip_data_by_dumper_id.dart';
import '../../Provider/get_trip_date_provider.dart';
import '../../Provider/get_weighbridge_trip_by_date_provider.dart';
import '../../Provider/material_supervisord_dashboard_provider.dart';
import '../../Provider/weighbridge_dashboard_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../api/api.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../const/socket.dart';
import '../../models/get_all_dumpers_List_model.dart';
import '../../models/get_tripData_by_dumper_id_model.dart';
import '../../widgets/drop_down_widget.dart';
import '../../widgets/trip_details_row.dart';
import '../../const/resizing.dart';

class StockpileWeighbridgeTripsScreen extends ConsumerStatefulWidget {
  const StockpileWeighbridgeTripsScreen({super.key});

  @override
  ConsumerState<StockpileWeighbridgeTripsScreen> createState() =>
      _StockpileWeighbridgeTripsScreenState();
}

class _StockpileWeighbridgeTripsScreenState
    extends ConsumerState<StockpileWeighbridgeTripsScreen> {
  TextEditingController inputController = TextEditingController();
  TextEditingController feedBackController = TextEditingController();
  final SocketService _socketService = SocketService();

  String? errorMessage;
  Color messageColor = Colors.green;
  bool obsecureText = true;
  String? material = 'Mineral';
  String? selectedOption;
  bool _isDropdownVisible = false;
  bool isValidWeight = false;
  List<DumperList>? dumperList;
  DumperList? dumperListId;
  TripDataList? dumperTrip;
  String? tokenData;

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
    // ref.refresh(getAllDumpersListProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        ref.refresh(getAllDumpersListProvider);
      });
    });
    _socketService.initializeSocket();
    _socketService.onEvent('apiData', (data) {
      appPrint('demperlist: ${data['weighbridgeDumperList']}');
      if (mounted) {
        setState(() {
          dumperList = (data['weighbridgeDumperList'] as List)
              .map((item) => DumperList.fromJson(item))
              .toList();
        });
      }
    });
  }

  void validateInput(String value) {
    // Regular expression to match formats like X, XX, X.X, XX.XX
    final RegExp regExp = RegExp(r'^\d{1,2}(\.\d{1,2})?$');

    setState(() {
      if (value.isEmpty) {
        errorMessage = null; // No validation message if field is empty
        isValidWeight = false;
      } else if (!regExp.hasMatch(value)) {
        errorMessage = 'Enter a valid weight in the range 00.00 to 99.99';
        messageColor = Colors.red;
        isValidWeight = false;
      } else {
        errorMessage = 'Valid weight';
        messageColor = Colors.green;
        isValidWeight = true;
      }
    });
  }

  Future<void> _loadLoginToken() async {
    AppSharedPrefrence.appSharedPrefrence.getToken().then((value) {
      setState(() {
        tokenData = value;
        print("tyyyyyyyyyyyyyyyyyy $tokenData");
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getDumperDataList = ref.watch(getAllDumpersListProvider);
    final getTripData = ref.watch(getTripDataByDumperIdProvider(
      dumperListId?.id ?? '',
    ));

    getDumperDataList.when(
      data: (completeDumpersData) async {
        dumperList = completeDumpersData?.dumpers;
        // setState(() {});
        // print('dumperList ${dumperList}');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    getTripData.when(
      data: (dumperTripData) {
        dumperTrip = dumperTripData?.tripData;
        // setState(() {});
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    submitAddWeighbridgeData() async {
      var api = ApiService();
      var response = await api.getAddWeighbridgeData(
        dumperId: dumperListId?.id ?? '',
        tripId: dumperTrip?.id ?? '',
        weight: inputController.text,
        mineId: dumperTrip?.pit?.mineId?.id ?? '',
        material: dumperTrip?.material ?? '',
        loadingId: dumperTrip?.loading?.id ?? '',
        loadingOperatorId: dumperTrip?.loadingOperator?.id ?? '',
        destinationId: dumperTrip?.destination?.id ?? '',
        dumperOperatorId: dumperTrip?.dumperOperator?.id ?? '',
        token: tokenData,
        feedBack: feedBackController.text,
      );

      if (response?.message == 'Weighbridge data not added') {
        notify(
          context: context,
          text: response?.message ?? '',
          color: primaryColor,
        );
      } else {
        print('response?.message ${response?.message}');
        // ref.refresh(tripBySupervisorProvider(tokenData));
        ref.refresh(getAllDumpersListProvider);
        ref.refresh(getWeighbridgeDashboardProvider);
        ref.refresh(getAllTripByDateProvider);
        ref.refresh(getAllMaterialSupervisordDashboardProvider);
        ref.refresh(getAllWeighbridgeTripByDateProvider);
        // ref.refresh(getTripDataByDumperIdProvider(dumperListId?.id ?? ''));
        setState(() {
          dumperTrip = null;
        });

        notify(
          context: context,
          text: response?.message ?? '',
          color: primaryColor,
        );

        setState(() {
          selectedOption = null;
          dumperListId = null;
          inputController.clear();
          feedBackController.clear();
          dumperTrip = null;
        });
      }
    }

    // bool notvalid() {
    //   if (inputController.text.trim().isEmpty) {
    //     return true;
    //   }
    //   return false;
    // }

    bool notvalid() {
      return !isValidWeight || inputController.text.trim().isEmpty;
    }

    return SafeArea(
      child: Screen(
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
              onPressed: notvalid() ? null : submitAddWeighbridgeData,
              child: const Text(
                'Submit',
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
            automaticallyImplyLeading: false,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // Adjust the alignment as needed
              children: [
                Text(
                  'Add Tonnage',
                  style: TextStyle(
                    color: Color(0xFF1E1E1E),
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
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
              hint: 'Select Truck Id',
              options: dumperList?.map((e) => e.dumperNumber).toList(),
              selectedItem: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value;
                  dumperListId = dumperList?.firstWhere(
                    (element) => element.dumperNumber == selectedOption,
                  );
                  ref.refresh(
                      getTripDataByDumperIdProvider(dumperListId?.id ?? ''));
                  print('Selected Truck Id:()()()()()()() ${dumperListId?.id}');
                });
                ref.refresh(
                    getTripDataByDumperIdProvider(dumperListId?.id ?? ''));
              },
            ),
            const SizedBox(height: 25),
            if (selectedOption != null)
              Center(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isDropdownVisible = !_isDropdownVisible;
                    });
                  },
                  child: Container(
                    width: 110.w,
                    height: 25.h,
                    decoration: ShapeDecoration(
                      color: Color.fromARGB(255, 228, 226, 226),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isDropdownVisible = !_isDropdownVisible;
                          });
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            // Space between icon and text
                            Text(
                              _isDropdownVisible
                                  ? "Hide Details"
                                  : "View Details",
                              style: TextStyle(
                                color: _isDropdownVisible
                                    ? Color(0xFF1E1E1E)
                                    : Colors.amber,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                              ),
                            ),
                            SizedBox(width: 5),
                            SvgPicture.asset(
                              _isDropdownVisible
                                  ? 'assets/icons/down.svg'
                                  : 'assets/icons/up.svg',
                              // ignore: deprecated_member_use
                              color: _isDropdownVisible
                                  ? Color(0xFF1E1E1E)
                                  : Colors.amber,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 10),
            if (_isDropdownVisible)
              Container(
                  height: 280.0.h(),
                  width: double.infinity,
                  alignment: Alignment.topLeft,
                  decoration: ShapeDecoration(
                    color: Color.fromARGB(255, 228, 226,
                        226), // Set the color here within the decoration
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(5), // Set the border radius
                    ),
                  ),
                  child: Container(
                    margin: EdgeInsets.only(left: 15, top: 15),
                    child: Column(
                      children: [
                        SizedBox(height: 3.h),
                        if (dumperTrip != null) ...[
                          TripDetailsRow(
                              title: 'Mine ID:',
                              value: dumperTrip?.pit?.mineId?.mineCode ?? ''),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Loading unit ID:',
                            value:
                                dumperTrip?.loadingOperator?.operatorName ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Loading Operator:',
                            value:
                                dumperTrip?.loadingOperator?.operatorName ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Material:',
                            value: dumperTrip?.material ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Dumper ID:',
                            value: dumperTrip?.dumper?.dumperNumber ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Dumper Operator:',
                            value:
                                dumperTrip?.dumperOperator?.operatorName ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'End Time:',
                            value: dumperTrip?.loadingEndTime ?? '',
                          ),
                          SizedBox(height: 12.h),
                          TripDetailsRow(
                            title: 'Select Destination:',
                            value:
                                dumperTrip?.destination?.destinationName ?? '',
                          ),
                          SizedBox(height: 12.h),
                        ] else ...[
                          const Center(
                            child: Text(
                              "No data available",
                              style: TextStyle(
                                color: Color(0xFF1E1E1E),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                height: 0,
                              ),
                            ),
                          )
                        ],
                      ],
                    ),
                  )),
            const SizedBox(
              height: 20,
            ),
            if (selectedOption != null)
              // Container(
              //   width: 190.w,
              //   child: TextField(
              //     onChanged: (value) {
              //       setState(() {});
              //     },
              //     controller: inputController,
              //     keyboardType: TextInputType.number,
              //     decoration: InputDecoration(
              //       filled: true,
              //       isDense: true,
              //       fillColor: Colors.white,
              //       border: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(10),
              //       ),
              //       hintText: 'Enter Weight (in Ton)',
              //     ),
              //   ),
              // ),
              Container(
                width: 190.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      // width: 190.w,
                      child: TextField(
                        onChanged: (value) {
                          validateInput(value);
                        },
                        controller: inputController,
                        keyboardType:
                            TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          filled: true,
                          isDense: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: 'Enter Weight (in Ton)',
                        ),
                      ),
                    ),
                    if (errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          errorMessage!,
                          style: TextStyle(color: messageColor),
                        ),
                      ),
                  ],
                ),
              ),
            const SizedBox(
              height: 20,
            ),
            if (selectedOption != null)
              Container(
                width: 323.w,
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      feedBackController.text = value;
                    });
                  },
                  controller: feedBackController,
                  // keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    filled: true,
                    isDense: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Input Remark',
                  ),
                ),
              ),
          ]),
    );
  }
}
