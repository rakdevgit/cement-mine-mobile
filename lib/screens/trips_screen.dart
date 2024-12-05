import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/const/appPrint.dart';
import 'package:resize/resize.dart';
import '../Provider/get_trip_date_provider.dart';
import '../Provider/provider_container.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/constant.dart';
import '../models/get_trip_by_date_model.dart';
import '../widgets/filter_button.dart';
import '../widgets/page.dart';
import 'search_page.dart';
import '../const/resizing.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class TripsPage extends ConsumerStatefulWidget {
  const TripsPage({super.key});

  @override
  ConsumerState<TripsPage> createState() => _TripsPageState();
}

class _TripsPageState extends ConsumerState<TripsPage> {
  String? material = 'Mineral';
  int _selectedFilterIndex = 0;
  IO.Socket? socket;
  // String? tokenData;
  List<GetTripByDateModelData>? getAllTripDataByDate;
  GetTripByDateModelData? listOfTripData;

  @override
  void initState() {
    super.initState();
    // loadLoginToken();
    // initializeSocket();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        ref.refresh(getAllTripByDateProvider);
      });
    });
  }

  // void initializeSocket() {
  //   socket = IO.io('http://192.168.29.83:8004', <String, dynamic>{
  //     'transports': ['websocket'],
  //     'autoConnect': true,
  //     'reconnection': true,
  //   });

  //   socket?.on('connect', (_) {
  //     print('Connected to socket server');
  //   });

  //   socket?.on('disconnect', (_) {
  //     print('Disconnected from socket server');
  //   });

  //   socket?.on('tripData', (data) {
  //     print('Received trip data: $data');
  //     setState(() {
  //       listOfTripData = GetTripByDateModelData.fromJson(data);
  //     });
  //   });

  //   socket?.on('error', (data) {
  //     print('Socket error: $data');
  //   });

  //   socket?.connect();
  // }

  // Future<void> loadLoginToken() async {
  //   final value = await AppSharedPrefrence.appSharedPrefrence.getToken();
  //   setState(() {
  //     tokenData = value;
  //     print("tokenData()()()() $tokenData");
  //   });
  // }

  List<GetTripByDateModelData> _filteredTrips() {
    if (_selectedFilterIndex == 0) {
      return getAllTripDataByDate ?? [];
    } else if (_selectedFilterIndex == 1) {
      return getAllTripDataByDate
              ?.where((trip) =>
                  trip.material?.toLowerCase() == 'mineral' ||
                  trip.material?.toLowerCase() != 'waste')
              .toList() ??
          [];
    } else if (_selectedFilterIndex == 2) {
      return getAllTripDataByDate
              ?.where((trip) => trip.material?.toLowerCase() == 'waste')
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
    final getTripByDateData = ref.watch(getAllTripByDateProvider);

    getTripByDateData.when(
      data: (completeDumpersData) async {
        setState(() {
          getAllTripDataByDate = completeDumpersData?.data;
        });
        appPrint('getAllTripDataByDate ${getAllTripDataByDate}');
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
              FilterButton(
                title: 'All Trips',
                count: getAllTripDataByDate?.length ?? 0,
                isSelected: _selectedFilterIndex == 0,
                onTap: () {
                  setState(() {
                    _selectedFilterIndex = 0;
                  });
                  ref.refresh(getAllTripByDateProvider);
                },
              ),

              // Minerals Button
              FilterButton(
                title: 'Minerals',
                isSelected: _selectedFilterIndex == 1,
                onTap: () {
                  setState(() {
                    _selectedFilterIndex = 1;
                  });
                  ref.refresh(getAllTripByDateProvider);
                },
                icon: 'assets/icons/stone.svg',
                count: getAllTripDataByDate
                        ?.where((trip) =>
                            trip.material?.toLowerCase() == 'mineral' ||
                            trip.material?.toLowerCase() != 'waste')
                        .length ??
                    0,
              ),

              // Waste Button
              FilterButton(
                title: 'Waste',
                isSelected: _selectedFilterIndex == 2,
                onTap: () {
                  setState(() {
                    _selectedFilterIndex = 2;
                  });
                  ref.refresh(getAllTripByDateProvider);
                },
                icon: 'assets/icons/waste.svg',
                count: getAllTripDataByDate
                        ?.where(
                            (trip) => trip.material?.toLowerCase() == 'waste')
                        .length ??
                    0,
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
                      ? const Center(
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
                              height: 165.h,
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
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
                                            width: 76.0.w(),
                                            height: 25.0.h(),
                                            alignment: Alignment.center,
                                            decoration: ShapeDecoration(
                                              color:
                                                  listOfTripData.tripStatus ==
                                                          'InProgress'
                                                      ? const Color(0xFFF49025)
                                                      : Colors.green,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                            child: Text(
                                              listOfTripData.tripStatus ?? '',
                                              style: const TextStyle(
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
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                                          ?.destinationName
                                                          .toString() ??
                                                      'Unknown Destination',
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
                                            '${_extractTime(listOfTripData.loadingStartTime ?? '')} ',
                                            // - ${_extractTime(listOfTripData.loadingEndTime ?? '')}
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
          )
        ],
      ),
    );
  }
}
