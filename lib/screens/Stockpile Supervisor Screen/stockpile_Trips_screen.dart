import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/get_all_dumpers_list_provider.dart';
import '../../Provider/get_all_stockpile_dumper_provider.dart';
import '../../Provider/get_stockpile_trip_dumper_id_provider.dart';
import '../../Provider/get_trip_by_supervisor_provider.dart';
import '../../Provider/get_trip_data_by_dumper_id.dart';
import '../../Provider/get_trip_date_provider.dart';
import '../../Provider/material_supervisord_dashboard_provider.dart';
import '../../Provider/stockpile_dashboard_data_provider.dart';
import '../../Provider/stockpile_trip_data_provider.dart';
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

class StockpileTripsScreen extends ConsumerStatefulWidget {
  const StockpileTripsScreen({super.key});

  @override
  ConsumerState<StockpileTripsScreen> createState() =>
      _StockpileTripsScreenState();
}

class _StockpileTripsScreenState extends ConsumerState<StockpileTripsScreen> {
  TextEditingController inputController = TextEditingController();
  TextEditingController feedBackController = TextEditingController();
  final SocketService _socketService = SocketService();
  bool obsecureText = true;
  String? material = 'Mineral';
  String? selectedOption;
  bool _isDropdownVisible = false;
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
        ref.refresh(getAllStockpileDumpersListProvider);
      });
    });

    _socketService.initializeSocket();
    _socketService.onEvent('apiData', (data) {
      appPrint('stockpileDumpertripList: $data.stockpileDumpertripList');
      if (mounted) {
        setState(() {
          dumperList = data.stockpileDumpertripList?.dumpers;
        });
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

  void handleCompleteTrip() async {
    appPrint("click");
    final api = ref.read(apiProvider);
    var response = await api.stockpileCompleteTrip(tripId: dumperTrip?.id);
    if (response!.isNotEmpty) {
      ref.refresh(getAllStockpileDumpersListProvider);
      ref.refresh(
          getStockpileTripDataByDumperIdProvider(dumperListId?.id ?? ''));
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getDumperDataList = ref.watch(getAllStockpileDumpersListProvider);
    final getTripData = ref
        .watch(getStockpileTripDataByDumperIdProvider(dumperListId?.id ?? ''));

    getDumperDataList.when(
      data: (completeDumpersData) async {
        dumperList = completeDumpersData?.dumpers;
        // print('dumperList ${dumperList}');
        if (!mounted) return;
        setState(() {});
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    getTripData.when(
      data: (dumperTripData) {
        dumperTrip = dumperTripData?.tripData;
        if (!mounted) return;
        setState(() {});
      },
      loading: () => CircularProgressIndicator(),
      error: (error, stack) {
        print(error);
      },
    );

    handleCompleteTrip() async {
      appPrint("click");
      final api = ref.read(apiProvider);
      var response = await api.stockpileCompleteTrip(tripId: dumperTrip?.id);
      appPrint(response);

      if (response!.isNotEmpty) {
        // ref.refresh(tripBySupervisorProvider(tokenData));
        ref.refresh(getAllStockpileDumpersListProvider);
        ref.refresh(getAllStockpileTripDataProvider);
        ref.refresh(
          getStockpileDashboardProvider,
        );
        ref.refresh(
          getAllTripByDateProvider,
        );
        ref.refresh(
          getWeighbridgeDashboardProvider,
        );
        ref.refresh(
          getAllMaterialSupervisordDashboardProvider,
        );
        // ref.refresh(
        //     getStockpileTripDataByDumperIdProvider(dumperListId?.id ?? ''));

        appPrint("response $response");
        notify(
          context: context,
          text: 'Trip completed successfully',
          color: primaryColor,
        );
      } else {
        notify(
          context: context,
          text: 'Something Went Wong',
          color: primaryColor,
        );
      }

      setState(() {
        selectedOption = null;
        dumperListId = null;
      });
    }

    return SafeArea(
      child: Screen(
          floatingActionButton: SizedBox(
            width: 320.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                // disabledBackgroundColor: Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: () async {
                handleCompleteTrip();
              },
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
                // GestureDetector(
                //   onTap: () {
                //     showDialog(
                //       context: context,
                //       builder: (BuildContext context) {
                //         return Dialog(
                //           shape: RoundedRectangleBorder(
                //             borderRadius: BorderRadius.circular(10),
                //           ),
                //           child: Container(
                //             height: 350.h,
                //             child: SingleChildScrollView(
                //               child: Column(
                //                 children: [
                //                   for (var colorInfo in [
                //                     {
                //                       'color': Colors.red,
                //                       'name': 'Material extraction completed'
                //                     },
                //                     {
                //                       'color': Colors.green,
                //                       'name': 'Stockpile Weighbridge completed'
                //                     },
                //                     {
                //                       'color': Colors.blue,
                //                       'name': 'Processing Plant Feeding completed'
                //                     },

                //                     {
                //                       'color': Colors.yellow,
                //                       'name': 'Processing Plant Product completed'
                //                     },
                //                     {
                //                       'color': Colors.orange,
                //                       'name': 'Dispatch Weighbridge completed'
                //                     },
                //                     {
                //                       'color': Colors.purple,
                //                       'name': 'Mine Check Out Post completed'
                //                     },
                //                   ])
                //                     Container(
                //                       margin: EdgeInsets.all(17.h),
                //                       child: Row(
                //                         children: [
                //                           CircleAvatar(
                //                             backgroundColor:
                //                                 colorInfo['color'] as Color,
                //                             radius: 12,
                //                           ),
                //                           SizedBox(width: 8),
                //                           Text(
                //                             colorInfo['name'] as String,
                //                             style: TextStyle(
                //                               color: Color(0xFF1E1E1E),
                //                               fontSize: 16,
                //                               fontWeight: FontWeight.w600,
                //                             ),
                //                           )
                //                         ],
                //                       ),
                //                     ),
                //                 ],
                //               ),
                //             ),
                //           ),
                //         );
                //       },
                //     );
                //   },
                //   child: Icon(
                //     Icons.filter_list,
                //     color: Color(0xFF1E1E1E),
                //   ),
                // ),
              ],
            ),
            // bottom: AppBar(
            //   title: const TripsFilterWidget(),
            //   backgroundColor: Colors.transparent,
            //   elevation: 0,
            //   surfaceTintColor: Colors.transparent,
            // ),
          ),
          children: [
            const SizedBox(
              height: 15,
            ),

            // DropDownWidget(
            //   showSearchBox: true,
            //   hint: 'Select Truck Id',
            //   options: dumperList?.map((e) => e.dumperNumber).toList(),
            //   onChanged: (value) {
            //     setState(() {
            //       selectedOption = value;
            //       dumperListId = dumperList?.firstWhere(
            //         (element) => element.dumperNumber == selectedOption,
            //       );
            //     });
            //   },
            // ),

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
                  print('Selected Truck Id: ${dumperListId?.id}');
                });
              },
            ),

            // DropdownButtonFormField<String>(
            //   decoration: InputDecoration(
            //     labelText: "Select Truck Id",
            //   ),
            //   items: dumperList?.map<DropdownMenuItem<String>>(
            //     (DumperList value) {
            //       return DropdownMenuItem<String>(
            //         value: value.dumperNumber,
            //         child:
            //             Text(dumperList!.map((e) => e.dumperNumber).toString()),
            //       );
            //     },
            //   ).toList(),
            //   onChanged: (String? newValue) async {
            //     setState(() {
            //       selectedOption = newValue;
            //       dumperListId = dumperList?.firstWhere(
            //         (element) => element.dumperNumber == selectedOption,
            //         // orElse: () =>   ,
            //       );
            //     });
            //   },
            //   value: selectedOption,
            // ),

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
                        const SizedBox(height: 10),
                        if (dumperTrip != null) ...[
                          TripDetailsRow(
                              title: 'Mine ID:',
                              value: dumperTrip?.pit?.mineId?.mineCode ?? ''),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Loading unit ID:',
                            value:
                                dumperTrip?.loadingOperator?.operatorName ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Loading Operator:',
                            value:
                                dumperTrip?.loadingOperator?.operatorName ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Material:',
                            value: dumperTrip?.material ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Dumper ID:',
                            value: dumperTrip?.dumper?.dumperNumber ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Dumper Operator:',
                            value:
                                dumperTrip?.dumperOperator?.operatorName ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'End Time:',
                            value: dumperTrip?.loadingEndTime ?? '',
                          ),
                          const SizedBox(height: 10),
                          TripDetailsRow(
                            title: 'Select Destination:',
                            value:
                                dumperTrip?.destination?.destinationName ?? '',
                          ),
                          const SizedBox(height: 10),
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

            // SizedBox(
            //   height: 400.h,
            // ),

            // Expanded(
            //   flex: 1,
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: primaryColor,
            //       disabledBackgroundColor: Colors.grey,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(10),
            //       ),
            //       padding: const EdgeInsets.symmetric(vertical: 15),
            //     ),
            //     onPressed: notvalid() ? null : login,
            //     child: const Text(
            //       'Submit',
            //       style: TextStyle(
            //         color: Color(0xFF1E1E1E),
            //         fontSize: 18,
            //         fontFamily: 'Lato',
            //         fontWeight: FontWeight.w500,
            //         height: 0,
            //       ),
            //     ),
            //   ),
            // )
          ]),
    );
  }
}
