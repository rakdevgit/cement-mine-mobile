// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:oremetrics/models/task_model.dart';
// import 'package:oremetrics/screens/trip_detail_screen.dart';
// import 'package:oremetrics/widgets/page.dart';
// import 'package:oremetrics/widgets/trips_filter_widget.dart';
// import 'package:resize/resize.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../Provider/initial_form_provider.dart';
// import '../../Provider/selected_tripfilter_provider.dart';
// import '../../Provider/trips_provider.dart';
// import '../../const/constant.dart';
// import '../../widgets/trips_card_widget.dart';
// import 'processing_plant_trip_detail_screen.dart';

// class ProcessingPlantTripsScreen extends ConsumerStatefulWidget {
//   const ProcessingPlantTripsScreen({super.key});

//   @override
//   ConsumerState<ProcessingPlantTripsScreen> createState() =>
//       _ProcessingPlantTripsScreenState();
// }

// class _ProcessingPlantTripsScreenState
//     extends ConsumerState<ProcessingPlantTripsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     bool setIsActive = true;
//     String? material = 'Mineral';
//     final formdata = ref.watch(initialFormProvider);
//     TabController _tabController;

//     final filter = ref.watch(selectedTripTypeProvider);
//     final trips = ref.watch(tripsProvider);
//     List<TaskModel> displayTrips;

//     @override
//     void initState() {
//       super.initState();
//       _tabController = TabController(
//           length: 2, vsync: this); // Ensure length matches the number of tabs
//     }

//     @override
//     void dispose() {
//       _tabController.dispose();
//       super.dispose();
//     }

//     formdata.when(
//       data: (completeData) {
//         material = completeData?.data?.material?.first ?? 'Mineral';
//       },
//       loading: () => null,
//       error: (error, stack) {
//         print(error);
//       },
//     );

//     filter == TripType.all
//         ? displayTrips = trips
//         : filter == TripType.minerals
//             ? displayTrips =
//                 trips.where((trip) => trip.material == material).toList()
//             : displayTrips =
//                 trips.where((trip) => trip.material != material).toList();

//     return DefaultTabController(
//       length: 2, // Number of tabs
//       child: Scaffold(
//         appBar: AppBar(
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//             surfaceTintColor: Colors.transparent,
//             automaticallyImplyLeading: false,
//             title: TabBar(
//               labelColor: Colors.black, // Color for the active tab
//               unselectedLabelColor: Colors.grey, // Color for the inactive tabs
//               tabs: [
//                 Tab(
//                   child: Text(
//                     'Ongoing feeding',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontFamily: 'Lato',
//                       fontWeight: FontWeight.w600,
//                       height: 0,
//                     ),
//                   ),
//                 ),
//                 Tab(
//                   child: Text(
//                     'Completed',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontFamily: 'Lato',
//                       fontWeight: FontWeight.w600,
//                       height: 0,
//                     ),
//                   ),
//                 ),
//               ],
//             )),
//         body: Column(
//           children: [
//             Expanded(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   // Content for Tab 1
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   for (final trip in displayTrips)
//                     Container(
//                         margin: const EdgeInsets.only(bottom: 15),
//                         child: GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) =>
//                                           ProcessingPlantTripDetailScreen(
//                                             trip: trip,
//                                             completed: false,
//                                           )));
//                             },
//                             child: TripsCardWidget(
//                                 trip: trip, showDestinationName: false))),

//                   // Content for Tab 2
//                   for (final trip in displayTrips)
//                     Container(
//                         margin: const EdgeInsets.only(bottom: 15),
//                         child: GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) =>
//                                           ProcessingPlantTripDetailScreen(
//                                             trip: trip,
//                                             completed: false,
//                                           )));
//                             },
//                             child: TripsCardWidget(
//                                 trip: trip, showDestinationName: false))),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//     // return Screen(
//     //     appBar: AppBar(
//     //       backgroundColor: Colors.transparent,
//     //       elevation: 0,
//     //       surfaceTintColor: Colors.transparent,
//     //       automaticallyImplyLeading: false,
//     //       title: Row(
//     //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     //         children: [
//     //           Text(
//     //             'Ongoing Trips',
//     //             style: TextStyle(
//     //               color: Color(0xFF1E1E1E),
//     //               fontSize: 22,
//     //               fontWeight: FontWeight.w600,
//     //             ),
//     //           ),
//     //           // GestureDetector(
//     //           //   onTap: () {
//     //           //     showDialog(
//     //           //       context: context,
//     //           //       builder: (BuildContext context) {
//     //           //         return Dialog(
//     //           //           shape: RoundedRectangleBorder(
//     //           //             borderRadius: BorderRadius.circular(10),
//     //           //           ),
//     //           //           child: Container(
//     //           //             height: 350.h,
//     //           //             child: SingleChildScrollView(
//     //           //               child: Column(
//     //           //                 children: [
//     //           //                   for (var colorInfo in [
//     //           //                     {
//     //           //                       'color': Colors.red,
//     //           //                       'name': 'Material extraction completed'
//     //           //                     },
//     //           //                     {
//     //           //                       'color': Colors.green,
//     //           //                       'name': 'Stockpile Weighbridge completed'
//     //           //                     },
//     //           //                     {
//     //           //                       'color': Colors.blue,
//     //           //                       'name': 'Processing Plant Feeding completed'
//     //           //                     },
//     //           //                     {
//     //           //                       'color': Colors.yellow,
//     //           //                       'name': 'Processing Plant Product completed'
//     //           //                     },
//     //           //                     {
//     //           //                       'color': Colors.orange,
//     //           //                       'name': 'Dispatch Weighbridge completed'
//     //           //                     },
//     //           //                     {
//     //           //                       'color': Colors.purple,
//     //           //                       'name': 'Mine Check Out Post completed'
//     //           //                     },
//     //           //                   ])
//     //           //                     Container(
//     //           //                       margin: EdgeInsets.all(17.h),
//     //           //                       child: Row(
//     //           //                         children: [
//     //           //                           CircleAvatar(
//     //           //                             backgroundColor:
//     //           //                                 colorInfo['color'] as Color,
//     //           //                             radius: 12,
//     //           //                           ),
//     //           //                           SizedBox(width: 8),
//     //           //                           Text(
//     //           //                             colorInfo['name'] as String,
//     //           //                             style: TextStyle(
//     //           //                               color: Color(0xFF1E1E1E),
//     //           //                               fontSize: 16,
//     //           //                               fontWeight: FontWeight.w600,
//     //           //                             ),
//     //           //                           )
//     //           //                         ],
//     //           //                       ),
//     //           //                     ),
//     //           //                 ],
//     //           //               ),
//     //           //             ),
//     //           //           ),
//     //           //         );
//     //           //       },
//     //           //     );
//     //           //   },
//     //           //   child: Icon(
//     //           //     Icons.filter_list,
//     //           //     color: Color(0xFF1E1E1E),
//     //           //   ),
//     //           // ),
//     //         ],
//     //       ),

//     //       // bottom: AppBar(
//     //       //   title: const TripsFilterWidget(),
//     //       //   backgroundColor: Colors.transparent,
//     //       //   elevation: 0,
//     //       //   surfaceTintColor: Colors.transparent,
//     //       // ),
//     //     ),
//     //     children: [
//     //       // const SizedBox(
//     //       //   height: 20,
//     //       // ),
//     //       // Row(
//     //       //   mainAxisAlignment: MainAxisAlignment.spaceAround,
//     //       //   children: [
//     //       //     Text(
//     //       //       'Total Trips: ${trips.length}',
//     //       //       style: const TextStyle(
//     //       //         color: Color(0xFF1E1E1E),
//     //       //         fontSize: 16,
//     //       //         fontWeight: FontWeight.w600,
//     //       //         height: 0,
//     //       //       ),
//     //       //     ),
//     //       //     Row(
//     //       //       children: [
//     //       //         SvgPicture.asset('assets/icons/stone.svg',
//     //       //             width: 20, height: 20),
//     //       //         Text(
//     //       //           ' ${trips.where((trip) => trip.material == material).length}',
//     //       //           style: const TextStyle(
//     //       //             color: Color(0xFF1E1E1E),
//     //       //             fontSize: 16,
//     //       //             fontWeight: FontWeight.w500,
//     //       //             height: 0,
//     //       //           ),
//     //       //         ),
//     //       //       ],
//     //       //     ),
//     //       //     Row(
//     //       //       children: [
//     //       //         SvgPicture.asset('assets/icons/waste.svg',
//     //       //             width: 17, height: 17),
//     //       //         Text(
//     //       //           ' ${trips.where((trip) => trip.material != material).length}',
//     //       //           style: const TextStyle(
//     //       //             color: Color(0xFF1E1E1E),
//     //       //             fontSize: 16,
//     //       //             fontWeight: FontWeight.w500,
//     //       //             height: 0,
//     //       //           ),
//     //       //         ),
//     //       //       ],
//     //       //     ),
//     //       //   ],
//     //       // ),
//     //       const SizedBox(
//     //         height: 20,
//     //       ),
//     //       for (final trip in displayTrips)
//     //         Container(
//     //             margin: const EdgeInsets.only(bottom: 15),
//     //             child: GestureDetector(
//     //                 onTap: () {
//     //                   Navigator.push(
//     //                       context,
//     //                       MaterialPageRoute(
//     //                           builder: (context) =>
//     //                               ProcessingPlantTripDetailScreen(
//     //                                 trip: trip,
//     //                                 completed: false,
//     //                               )));
//     //                 },
//     //                 child: TripsCardWidget(
//     //                     trip: trip, showDestinationName: false))),
//     //     ]);
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../Provider/api_provider.dart';
import '../../Provider/completed_feeding_trip-Provider.dart';
import '../../Provider/get_track_list_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../const/constant.dart';
import '../../models/completed_feeding_trip_model.dart';
import '../../models/get_all_track_list_data_model.dart';

class ProcessingPlantTripsScreen extends ConsumerStatefulWidget {
  const ProcessingPlantTripsScreen({super.key});

  @override
  ConsumerState<ProcessingPlantTripsScreen> createState() =>
      _ProcessingPlantTripsScreenState();
}

class _ProcessingPlantTripsScreenState
    extends ConsumerState<ProcessingPlantTripsScreen>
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
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            title: TabBar(
              controller: _tabController,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: const [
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
