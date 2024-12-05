import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resize/resize.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/completed_feeding_trip-Provider.dart';
import '../../Provider/get_track_list_provider.dart';
import '../../Provider/get_trip_date_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/constant.dart';
import '../../models/completed_feeding_trip_model.dart';
import '../../models/get_all_track_list_data_model.dart';

class ProcessingProductTripsScreen extends ConsumerStatefulWidget {
  const ProcessingProductTripsScreen({super.key});

  @override
  ConsumerState<ProcessingProductTripsScreen> createState() =>
      _ProcessingProductTripsScreenState();
}

class _ProcessingProductTripsScreenState
    extends ConsumerState<ProcessingProductTripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? material = 'Mineral';
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  String? tokenData;
  List<TrackData>? trackListData;
  List<CompletedFeedingTripData>? completedFeedingData;
  TrackData? onGoingtrip;
  CompletedFeedingTripData? completedGoingtrip;

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadLoginToken() async {
    final value = await AppSharedPrefrence.appSharedPrefrence.getToken();
    setState(() {
      tokenData = value;
      print("tyyyyyyyyyyyyyyyyyy $tokenData");
    });
    // ref.refresh(
    //   getAllTrackListProvider(tokenData),
    // );
    // ref.refresh(
    //   getAllCompletedFeedingTripProvider(tokenData),
    // );
  }

  void handleEndFeedingTrip() async {
    print('handleEndFeedingTrip Clicked');
    // final taskForm = ref.read(taskFormProvider);
    final api = ref.read(apiProvider);
    await api.stopFeedingTrip(
      stopTripId: onGoingtrip?.id,
      endtime: dateFormat.format(DateTime.now()).toString(),
      token: tokenData,
    );

    ref.refresh(getAllTripByDateProvider);

    ref.refresh(
      getAllTrackListProvider(tokenData),
    );
    ref.refresh(
      getAllCompletedFeedingTripProvider(tokenData),
    );
  }

  @override
  Widget build(BuildContext context) {
    final getAllTrackList = ref.watch(getAllTrackListProvider(tokenData));
    final getAllFeedingCompletedTrips =
        ref.watch(getAllCompletedFeedingTripProvider(tokenData));
    // ref.refresh(
    //   getAllTrackListProvider(tokenData),
    // );
    // ref.refresh(
    //   getAllCompletedFeedingTripProvider(tokenData),
    // );

    getAllTrackList.when(
      data: (completeDumpersData) async {
        trackListData = completeDumpersData?.data;

        print('trackListData ${trackListData}');
        setState(() {});
        // ref.refresh(
        //   getAllTrackListProvider(tokenData),
        // );
        // ref.refresh(
        //   getAllCompletedFeedingTripProvider(tokenData),
        // );
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    getAllFeedingCompletedTrips.when(
      data: (completeDumpersData) async {
        completedFeedingData = completeDumpersData?.data;

        print('trackListData ${completedFeedingData}');
        setState(() {});
        // ref.refresh(
        //   getAllTrackListProvider(tokenData),
        // );
        // ref.refresh(
        //   getAllCompletedFeedingTripProvider(tokenData),
        // );
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    return DefaultTabController(
      length: 2,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: TabBar(
              controller: _tabController,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(
                  child: Text(
                    'Ongoing feeding',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    'Completed',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 10),
                        Expanded(
                          // Ensures ListView takes available space
                          child: ListView.builder(
                            itemCount: trackListData?.length ?? 0,
                            itemBuilder: (context, index) {
                              onGoingtrip = trackListData![index];
                              return Container(
                                margin: const EdgeInsets.all(15),
                                child: Container(
                                  // height: 220.h,
                                  padding: const EdgeInsets.all(10),
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                          width: 1, color: Color(0xFFEBEBEB)),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/stone.svg',
                                                width: 20.w,
                                                height: 20.h,
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                onGoingtrip?.dumper
                                                        ?.dumperNumber ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF1E1E1E),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  height: 0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            width: 77,
                                            height: 25,
                                            alignment: Alignment.center,
                                            decoration: ShapeDecoration(
                                              color: const Color(0xFFF49025),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                            child: Text(
                                              onGoingtrip?.tripStatus ?? '',
                                              style: const TextStyle(
                                                color: Color(0xFF1E1E1E),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                height: 0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 11),
                                      const Divider(
                                          color: Color(0xFFEBEBEB),
                                          height: 0.5),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 160.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: Icon(
                                                  Icons.cloud_queue_sharp,
                                                  color: darkGrey,
                                                  size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                onGoingtrip?.weight ?? '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 130.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: SvgPicture.asset(
                                                'assets/icons/mountain1.svg',
                                                width: 11.w,
                                                height: 11.h,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                onGoingtrip?.stockpile
                                                        ?.stockpileName ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 150.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: SvgPicture.asset(
                                                'assets/icons/bike.svg',
                                                width: 12.w,
                                                height: 12.h,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                onGoingtrip?.dumper
                                                        ?.dumperNumber ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 130.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: Icon(
                                                  Icons.location_on_outlined,
                                                  color: darkGrey,
                                                  size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                onGoingtrip
                                                        ?.plantId?.plantName ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 300,
                                        height: 25,
                                        child: ListTile(
                                          leading: Icon(
                                              Icons.person_outline_rounded,
                                              color: darkGrey,
                                              size: 16),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            onGoingtrip?.loadingOperator
                                                    ?.operatorName ??
                                                '',
                                            style: const TextStyle(
                                              color: Color(0xFF757575),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              height: 0,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 300,
                                        height: 25,
                                        child: ListTile(
                                          leading: Icon(
                                              Icons.access_time_outlined,
                                              color: darkGrey,
                                              size: 16),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            onGoingtrip!.createdAt.toString(),
                                            style: const TextStyle(
                                              color: Color(0xFF757575),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              height: 0,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Center(
                                        child: Container(
                                          height: 40.h,
                                          width: 292.w,
                                          margin: EdgeInsets.only(
                                              top: 25.h, bottom: 10),
                                          child: GestureDetector(
                                            onTap: () {
                                              handleEndFeedingTrip();
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: primaryColor,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 10),
                                              child: const Center(
                                                child: Text(
                                                  'Stop',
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
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const SizedBox(height: 10),
                        Expanded(
                          // Ensures ListView takes available space
                          child: ListView.builder(
                            itemCount: completedFeedingData?.length ?? 0,
                            itemBuilder: (context, index) {
                              completedGoingtrip = completedFeedingData![index];

                              return Container(
                                margin: const EdgeInsets.all(15),
                                child: Container(
                                  height: 175.h,
                                  padding: const EdgeInsets.all(10),
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                          width: 1, color: Color(0xFFEBEBEB)),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/stone.svg',
                                                width: 20.w,
                                                height: 20.h,
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                completedGoingtrip?.dumper
                                                        ?.dumperNumber ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF1E1E1E),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  height: 0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            width: 77,
                                            height: 25,
                                            alignment: Alignment.center,
                                            decoration: ShapeDecoration(
                                              color: Colors.green,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                            ),
                                            child: Text(
                                              completedGoingtrip?.tripStatus ??
                                                  '',
                                              style: const TextStyle(
                                                color: Color(0xFF1E1E1E),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                height: 0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 11),
                                      const Divider(
                                          color: Color(0xFFEBEBEB),
                                          height: 0.5),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 160.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: Icon(Icons.cloud_sharp,
                                                  color: darkGrey, size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip?.weight ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 132.w,
                                            height: 25.h,
                                            child: ListTile(
                                              leading: SvgPicture.asset(
                                                'assets/icons/mountain1.svg',
                                                width: 11.w,
                                                height: 11.h,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip?.stockpile
                                                        ?.stockpileName ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 150,
                                            height: 25,
                                            child: ListTile(
                                              leading: SvgPicture.asset(
                                                'assets/icons/bike.svg',
                                                width: 12.w,
                                                height: 12.h,
                                              ),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip?.dumper
                                                        ?.dumperNumber ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            height: 25,
                                            child: ListTile(
                                              leading: Icon(
                                                  Icons.location_on_outlined,
                                                  color: darkGrey,
                                                  size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip
                                                        ?.plantId?.plantName ??
                                                    '',
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 300,
                                        height: 25,
                                        child: ListTile(
                                          leading: Icon(
                                              Icons.person_outline_rounded,
                                              color: darkGrey,
                                              size: 16),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            completedGoingtrip?.loadingOperator
                                                    ?.operatorName ??
                                                '',
                                            style: const TextStyle(
                                              color: Color(0xFF757575),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              height: 0,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // SizedBox(
                                      //   width: 300,
                                      //   height: 25,
                                      //   child: ListTile(
                                      //     leading: Icon(
                                      //         Icons.access_time_outlined,
                                      //         color: darkGrey,
                                      //         size: 16),
                                      //     horizontalTitleGap: 2,
                                      //     contentPadding: EdgeInsets.zero,
                                      //     title: Text(
                                      //       trip.createdAt.toString(),
                                      //       style: const TextStyle(
                                      //         color: Color(0xFF757575),
                                      //         fontSize: 14,
                                      //         fontWeight: FontWeight.w400,
                                      //         height: 0,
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
                                          SizedBox(
                                            width: 150,
                                            height: 25,
                                            child: ListTile(
                                              leading: Icon(
                                                  Icons.watch_later_outlined,
                                                  color: darkGrey,
                                                  size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip!.createdAt
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            height: 25,
                                            child: ListTile(
                                              leading: Icon(
                                                  Icons.watch_later_rounded,
                                                  color: darkGrey,
                                                  size: 16),
                                              horizontalTitleGap: 2,
                                              contentPadding: EdgeInsets.zero,
                                              title: Text(
                                                completedGoingtrip!.updatedAt
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: Color(0xFF757575),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.h),
            ],
          )),
    );
  }
}
