import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/get_all_stockpile_dumper_provider.dart';
import '../../Provider/get_stockpile_trip_dumper_id_provider.dart';
import '../../Provider/get_trip_by_supervisor_provider.dart';
import '../../Provider/get_trip_date_provider.dart';
import '../../Provider/stockpile_dashboard_data_provider.dart';
import '../../Provider/stockpile_trip_data_provider.dart';
import '../../Provider/weighbridge_dashboard_data_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/appPrint.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../const/resizing.dart';
import '../../const/socket.dart';
import '../../models/get_all_dumpers_List_model.dart';
import '../../models/get_tripData_by_dumper_id_model.dart';
import '../../models/get_trip_by_supervisor_Model.dart';
import '../../models/stockpile_trip_model.dart';
import '../../widgets/filter_button.dart';
import '../search_page.dart';

class StockpileAllTripScreen extends ConsumerStatefulWidget {
  const StockpileAllTripScreen({super.key});

  @override
  ConsumerState<StockpileAllTripScreen> createState() =>
      _StockpileAllTripScreen();
}

class _StockpileAllTripScreen extends ConsumerState<StockpileAllTripScreen> {
  String? material = 'Mineral';
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  final SocketService _socketService = SocketService();
  String? tokenData;
  List<StockpileTripData>? getallStockpileTripsData;
  TripBySupervisorData? allTripBySupervisorData;
  int _selectedFilterIndex = 0;
  int? expandedIndex;
  bool isExpanded = false;
  List<bool> isExpandedList = List.generate(10, (_) => false);
  bool obsecureText = true;
  List<DumperList>? dumperList;
  DumperList? dumperListId;
  StockpileTripData? stockpileTripid;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          ref.refresh(getAllStockpileTripDataProvider);
        });
      }
    });
    _socketService.initializeSocket();
    _socketService.onEvent('apiData', (data) {
      appPrint('pitdata: $data.pitsData');
      if (mounted) {
        setState(() {
          getallStockpileTripsData = data.stockpileWeightdoneList;
        });
      }
    });
  }

  String _extractTime(String dateTimeString) {
    if (dateTimeString.isEmpty) {
      return '';
    }
    try {
      List<String> parts = dateTimeString.split(' ');
      if (parts.length >= 2) {
        return '${parts[parts.length - 2]} ${parts[parts.length - 1]}';
      }
      return '';
    } catch (e) {
      return '';
    }
  }

  List<StockpileTripData> _filteredTrips() {
    if (_selectedFilterIndex == 0) {
      // Incoming tab (InProgress)
      return getallStockpileTripsData
              ?.where((trip) => trip.tripStatus == 'InProgress')
              .toList() ??
          [];
    } else if (_selectedFilterIndex == 1) {
      // Completed tab
      return getallStockpileTripsData
              ?.where((trip) => trip.tripStatus == 'Completed')
              .toList() ??
          [];
    }
    return getallStockpileTripsData ?? [];
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final getStockpileTrips = ref.watch(getAllStockpileTripDataProvider);

    getStockpileTrips.when(
      data: (completeDumpersData) async {
        getallStockpileTripsData = completeDumpersData?.data;
        if (!mounted) return;
        setState(() {});
        print(
            'getAlltripBySupervisor============= ${getallStockpileTripsData}');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    handleCompleteTrip(String tripId) async {
      appPrint("click");
      final api = ref.read(apiProvider);
      var response = await api.stockpileCompleteTrip(tripId: tripId);
      appPrint(response);
      if (response == null) {
        appPrint("response $response");
        notify(
          context: context,
          text: 'Something Went Wong',
          color: primaryColor,
        );
      } else {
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

        notify(
          context: context,
          text: 'Trip completed successfully',
          color: primaryColor,
        );
      }
    }

    return SafeArea(
      child: Screen(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ongoing Trips',
                style: TextStyle(
                  color: Color(0xFF1E1E1E),
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 100.w),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchPage(),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.search,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
              ),
            ],
          ),
        ),
        children: [
          SizedBox(
            height: 15.0.h(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: 160.0.w(),
                height: 30.0.h(),
                child: FilterButton(
                  title: 'Incoming',
                  count: getallStockpileTripsData
                          ?.where((trip) => trip.tripStatus == 'InProgress')
                          .length ??
                      0,
                  isSelected: _selectedFilterIndex == 0,
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = 0;
                    });
                    ref.refresh(getAllStockpileTripDataProvider);
                  },
                ),
              ),

              // Completed Button
              Container(
                width: 160.0.w(),
                height: 30.0.h(),
                child: FilterButton(
                  title: 'Completed ',
                  isSelected: _selectedFilterIndex == 1,
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = 1;
                    });
                    ref.refresh(getAllStockpileTripDataProvider);
                  },
                  count: getallStockpileTripsData
                          ?.where((trip) => trip.tripStatus == 'Completed')
                          .length ??
                      0,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.0.h(),
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _filteredTrips().isEmpty
                      ? Center(
                          child: Text(
                            "No Trip Found",
                            style: TextStyle(
                              color: Color(0xFF1E1E1E),
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _filteredTrips().length,
                          itemBuilder: (context, index) {
                            final stockpileListTripData =
                                _filteredTrips()[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () => setState(() {
                                    isExpandedList[index] =
                                        !isExpandedList[index];
                                    expandedIndex =
                                        expandedIndex == index ? null : index;
                                  }),
                                  child: Container(
                                    padding: isExpandedList[index]
                                        ? EdgeInsets.all(10)
                                        : EdgeInsets.all(10),
                                    margin: isExpandedList[index]
                                        ? null
                                        : const EdgeInsets.symmetric(
                                            vertical: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: isExpandedList[index]
                                          ? const BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              topRight: Radius.circular(10),
                                            )
                                          : const BorderRadius.all(
                                              Radius.circular(10)),
                                      border: Border.all(
                                        color: const Color(0xFFEBEBEB),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/Star.png',
                                          fit: BoxFit.cover,
                                          alignment: Alignment.center,
                                        ),
                                        const SizedBox(width: 5),
                                        Expanded(
                                          child: Container(
                                            margin: const EdgeInsets.all(5),
                                            child: Text(
                                              stockpileListTripData
                                                      .dumper?.dumperNumber ??
                                                  '',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontFamily: 'Montserrat',
                                                fontWeight: FontWeight.w600,
                                                height: 1.2,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Container(
                                          width: 77,
                                          height: 25,
                                          alignment: Alignment.center,
                                          decoration: ShapeDecoration(
                                            color: stockpileListTripData
                                                        .tripStatus ==
                                                    'Completed'
                                                ? Colors.green
                                                : Color(0xFFF49025),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                          ),
                                          child: Text(
                                            stockpileListTripData.tripStatus ??
                                                '',
                                            style: const TextStyle(
                                              color: Color(0xFF1E1E1E),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              height: 1.2,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                if (isExpandedList[index])
                                  Container(
                                    height: stockpileListTripData.tripStatus ==
                                            'InProgress'
                                        ? 210
                                        : 165,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(10),
                                        bottomRight: Radius.circular(10),
                                      ),
                                      border: Border.all(
                                        color: const Color(0xFFEBEBEB),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Container(
                                      margin: EdgeInsets.only(
                                        left: 15.0.w(),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: SizedBox(
                                                  height: 32,
                                                  child: ListTile(
                                                    leading: SvgPicture.asset(
                                                      'assets/icons/arrow.svg',
                                                      width: 14,
                                                      height: 14,
                                                    ),
                                                    horizontalTitleGap: 2,
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                    title: Text(
                                                      stockpileListTripData
                                                              .pit?.pitName ??
                                                          '',
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF757575),
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 1.2,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: SizedBox(
                                                  height: 35,
                                                  child: ListTile(
                                                    leading: const Icon(
                                                      Icons
                                                          .location_on_outlined,
                                                      color: Colors.grey,
                                                      size: 17,
                                                    ),
                                                    horizontalTitleGap: 2,
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                    title: Text(
                                                      stockpileListTripData
                                                              .destination
                                                              ?.destinationName ??
                                                          '',
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF757575),
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 1.2,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 32,
                                            child: ListTile(
                                              leading: Image.asset(
                                                'assets/images/weight.png',
                                                width: 18,
                                                height: 18,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                stockpileListTripData.weight ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  height: 1.2,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 32,
                                            child: ListTile(
                                              leading: const Icon(
                                                Icons.person_outline_rounded,
                                                color: Colors.grey,
                                                size: 16,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                stockpileListTripData
                                                        .loadingOperator
                                                        ?.operatorName ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  height: 1.2,
                                                ),
                                              ),
                                            ),
                                          ),
                                          // SizedBox(
                                          //   height: 35,
                                          //   child: ListTile(
                                          //     leading: const Icon(
                                          //       Icons.access_time_outlined,
                                          //       color: Colors.grey,
                                          //       size: 16,
                                          //     ),
                                          //     horizontalTitleGap: 2,
                                          //     contentPadding: EdgeInsets.zero,
                                          //     title: Text(
                                          //       _extractTime(stockpileListTripData
                                          //               .loadingStartTime ??
                                          //           ''),
                                          //       style: const TextStyle(
                                          //         color: Color(0xFF757575),
                                          //         fontSize: 15,
                                          //         fontWeight: FontWeight.w400,
                                          //         height: 1.2,
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: SizedBox(
                                                  height: 35,
                                                  child: ListTile(
                                                    leading: const Icon(
                                                      Icons
                                                          .access_time_outlined,
                                                      color: Colors.grey,
                                                      size: 16,
                                                    ),
                                                    horizontalTitleGap: 2,
                                                    contentPadding:
                                                        EdgeInsets.zero,
                                                    title: Text(
                                                      _extractTime(
                                                          stockpileListTripData
                                                                  .loadingStartTime ??
                                                              ''),
                                                      style: const TextStyle(
                                                        color:
                                                            Color(0xFF757575),
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 1.2,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              if (stockpileListTripData
                                                      .tripStatus ==
                                                  'Completed')
                                                Expanded(
                                                  child: SizedBox(
                                                    height: 35,
                                                    child: ListTile(
                                                      leading: const Icon(
                                                        Icons
                                                            .access_time_outlined,
                                                        color: Colors.grey,
                                                        size: 16,
                                                      ),
                                                      horizontalTitleGap: 2,
                                                      contentPadding:
                                                          EdgeInsets.zero,
                                                      title: Text(
                                                        _extractTime(
                                                            stockpileListTripData
                                                                    .loadingEndTime ??
                                                                ''),
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF757575),
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          height: 1.2,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 15.0.h(),
                                          ),
                                          if (stockpileListTripData
                                                  .tripStatus ==
                                              'InProgress')
                                            Container(
                                              margin: EdgeInsets.only(
                                                  right: 17.0.w()),
                                              child: SizedBox(
                                                width: 340.0.w(),
                                                height: 40.0.h(),
                                                child: ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        primaryColor,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 10),
                                                  ),
                                                  onPressed: () =>
                                                      handleCompleteTrip(
                                                    stockpileListTripData.id ??
                                                        '',
                                                  ),
                                                  child: const Text(
                                                    'Stop',
                                                    style: TextStyle(
                                                      color: Color(0xFF303030),
                                                      fontSize: 16,
                                                      fontFamily: 'Lato',
                                                      fontWeight:
                                                          FontWeight.w500,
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
                              ],
                            );
                          },
                        ),
                ),
                SizedBox(height: 230.0.h()),
              ],
            ),
          ),
          SizedBox(height: 200.0.h()),
        ],
      ),
    );
  }
}
