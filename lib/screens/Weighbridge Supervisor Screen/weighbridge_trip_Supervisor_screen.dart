import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../../Provider/get_trip_by_supervisor_provider.dart';
import '../../Provider/get_trip_date_provider.dart';
import '../../Provider/get_weighbridge_trip_by_date_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/constant.dart';
import '../../models/get_trip_by_date_model.dart';
import '../../models/get_trip_by_supervisor_Model.dart';
import '../../const/resizing.dart';
import '../../widgets/filter_button.dart';
import '../search_page.dart';

class StockpileWeighbridgeAllTripScreen extends ConsumerStatefulWidget {
  const StockpileWeighbridgeAllTripScreen({super.key});

  @override
  ConsumerState<StockpileWeighbridgeAllTripScreen> createState() =>
      _StockpileWeighbridgeAllTripScreen();
}

class _StockpileWeighbridgeAllTripScreen
    extends ConsumerState<StockpileWeighbridgeAllTripScreen>
    with SingleTickerProviderStateMixin {
  String? material = 'Mineral';
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  String? tokenData;
  List<TripBySupervisorData>? getAlltripBySupervisor;
  TripBySupervisorData? allTripBySupervisorData;
  late TabController _tabController;
  bool isSelected = false;
  List<GetTripByDateModelData>? getAllTripDataByDate;
  GetTripByDateModelData? listOfTripData;
  int _selectedFilterIndex = 1;

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
    _tabController = TabController(
      length: 2,
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {});
    });
    // ref.refresh(getAllWeighbridgeTripByDateProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        ref.refresh(getAllTripByDateProvider);
        ref.refresh(getAllWeighbridgeTripByDateProvider);
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadLoginToken() async {
    AppSharedPrefrence.appSharedPrefrence.getToken().then((value) {
      setState(() {
        tokenData = value;
        print("tyyyyyyyyyyyyyyyyyy $tokenData");
      });
    });
  }

  // List<GetTripByDateModelData> _filteredTrips() {
  //   if (_selectedFilterIndex == 0) {
  //     // Incoming tab
  //     return getAllTripDataByDate
  //             ?.where((trip) => trip.isWeightDone == false)
  //             .toList() ??
  //         [];
  //   } else if (_selectedFilterIndex == 1) {
  //     // Weighed tab
  //     return getAllTripDataByDate
  //             ?.where((trip) => trip.isWeightDone == true)
  //             .toList() ??
  //         [];
  //   }
  //   return getAllTripDataByDate ?? [];
  // }

  List<GetTripByDateModelData> _filteredTrips() {
    if (_selectedFilterIndex == 0) {
      // Incoming tab
      return getAllTripDataByDate
              ?.where((trip) =>
                  trip.isWeightDone == false &&
                  trip.material?.toLowerCase() != 'waste')
              .toList() ??
          [];
    } else if (_selectedFilterIndex == 1) {
      // Weighed tab
      return getAllTripDataByDate
              ?.where((trip) =>
                  trip.isWeightDone == true &&
                  trip.material?.toLowerCase() != 'waste')
              .toList() ??
          [];
    }
    return getAllTripDataByDate ?? [];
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

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    // final getSupervisorTrip = ref.watch(tripBySupervisorProvider(
    //   tokenData,
    // ));
    final getTripByDateData = ref.watch(getAllWeighbridgeTripByDateProvider);

    // getSupervisorTrip.when(
    //   data: (completeDumpersData) async {
    //     getAlltripBySupervisor = completeDumpersData?.data;
    //     // setState(() {});
    //     print('getAlltripBySupervisor============= ${getAlltripBySupervisor}');
    //   },
    //   loading: () => null,
    //   error: (error, stack) {
    //     print(error);
    //   },
    // );

    getTripByDateData.when(
      data: (completeDumpersData) async {
        setState(() {
          getAllTripDataByDate = completeDumpersData?.data;
        });
        print(
            'getAllTripDataByDate>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> ${getAllTripDataByDate}');
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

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
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Container(
              //   width: 160.0.w(),
              //   height: 30.0.h(),
              //   child: FilterButton(
              //     title: 'Incoming',
              //     count: getAllTripDataByDate
              //             ?.where((trip) => trip.isWeightDone == false)
              //             .length ??
              //         0,
              //     isSelected: _selectedFilterIndex == 0,
              //     onTap: () {
              //       setState(() {
              //         _selectedFilterIndex = 0;
              //       });
              //     },
              //   ),
              // ),

              // // Weighed Button
              // Container(
              //   width: 160.0.w(),
              //   height: 30.0.h(),
              //   child: FilterButton(
              //     title: 'Weighed',
              //     isSelected: _selectedFilterIndex == 1,
              //     onTap: () {
              //       setState(() {
              //         _selectedFilterIndex = 1;
              //       });
              //     },
              //     icon: 'assets/icons/stone.svg',
              //     count: getAllTripDataByDate
              //             ?.where((trip) => trip.isWeightDone == true)
              //             .length ??
              //         0,
              //   ),
              // ),

              Container(
                width: 160.0.w(),
                height: 35.0.h(),
                child: FilterButton(
                  title: 'Incoming',
                  count: getAllTripDataByDate
                          ?.where((trip) =>
                              trip.isWeightDone == false &&
                              trip.material?.toLowerCase() != 'waste')
                          .length ??
                      0,
                  isSelected: _selectedFilterIndex == 0,
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = 0;
                    });
                    ref.refresh(getAllWeighbridgeTripByDateProvider);
                  },
                ),
              ),

              // Weighed Button
              Container(
                width: 160.0.w(),
                height: 35.0.h(),
                child: FilterButton(
                  title: 'Weighed',
                  icon: 'assets/icons/stone.svg',
                  count: getAllTripDataByDate
                          ?.where((trip) =>
                              trip.isWeightDone == true &&
                              trip.material?.toLowerCase() != 'waste')
                          .length ??
                      0,
                  isSelected: _selectedFilterIndex == 1,
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = 1;
                    });
                    ref.refresh(getAllWeighbridgeTripByDateProvider);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                // const SizedBox(height: 10),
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
                            final listOfTripData = _filteredTrips()[index];

                            return Container(
                              height: _selectedFilterIndex == 1 ? 200.h : 165.h,
                              padding: const EdgeInsets.all(10),
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(
                                      width: 1, color: Color(0xFFEBEBEB)),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              listOfTripData.material ==
                                                      'Mineral'
                                                  ? SvgPicture.asset(
                                                      'assets/icons/stone.svg',
                                                      width: 20.w,
                                                      height: 20.h)
                                                  : SvgPicture.asset(
                                                      'assets/icons/waste.svg',
                                                      width: 17.w,
                                                      height: 17.h),
                                              const SizedBox(width: 10),
                                              Text(
                                                listOfTripData
                                                        .dumper?.dumperNumber ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF1E1E1E),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.2,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            width: 77,
                                            height: 25,
                                            alignment: Alignment.center,
                                            decoration: ShapeDecoration(
                                              color:
                                                  listOfTripData.tripStatus ==
                                                          'Completed'
                                                      ? Colors.green
                                                      : Color(0xFFF49025),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                            child: Text(
                                              listOfTripData.tripStatus ?? '',
                                              style: TextStyle(
                                                color: Color(0xFF1E1E1E),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                height: 1.2,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      const Divider(
                                        color: Color(0xFFEBEBEB),
                                        height: 0.5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 200,
                                            height: 32,
                                            child: ListTile(
                                              leading: SvgPicture.asset(
                                                'assets/icons/arrow.svg',
                                                width: 14.w,
                                                height: 14.h,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                listOfTripData.pit?.pitName ??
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
                                            width: 115.w,
                                            height: 35.h,
                                            child: ListTile(
                                                leading: Icon(
                                                    Icons.location_on_outlined,
                                                    color: darkGrey,
                                                    size: 17),
                                                horizontalTitleGap: 2,
                                                contentPadding: EdgeInsets.zero,
                                                title: Text(
                                                  listOfTripData.destination
                                                          ?.destinationName ??
                                                      '',
                                                  style: const TextStyle(
                                                    color: Color(0xFF757575),
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w400,
                                                    height: 1.2,
                                                  ),
                                                )),
                                          ),
                                        ],
                                      ),
                                      if (_selectedFilterIndex == 1)
                                        SizedBox(
                                          width: 200,
                                          height: 32,
                                          child: ListTile(
                                            leading: Icon(
                                                Icons.line_weight_sharp,
                                                color: darkGrey,
                                                size: 16),
                                            horizontalTitleGap: 2,
                                            contentPadding: EdgeInsets.zero,
                                            title: Text(
                                              listOfTripData.weight ?? '',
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
                                        width: 200,
                                        height: 32,
                                        child: ListTile(
                                          leading: Icon(
                                              Icons.person_outline_rounded,
                                              color: darkGrey,
                                              size: 16),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            listOfTripData.dumperOperator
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
                                      SizedBox(
                                        width: 300,
                                        height: 35,
                                        child: ListTile(
                                          leading: Icon(
                                              Icons.access_time_outlined,
                                              color: darkGrey,
                                              size: 16),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            '${_extractTime(listOfTripData.loadingStartTime ?? '')}',
                                            // - ${_extractTime(listOfTripData.loadingEndTime ?? '')},
                                            style: const TextStyle(
                                              color: Color(0xFF757575),
                                              fontSize: 15,
                                              fontWeight: FontWeight.w400,
                                              height: 1.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                SizedBox(height: 250.0.h()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
