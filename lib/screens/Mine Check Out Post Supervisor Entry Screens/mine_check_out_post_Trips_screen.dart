import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/models/task_model.dart';
import 'package:oremetrics/screens/trip_detail_screen.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:oremetrics/widgets/trips_filter_widget.dart';
import 'package:resize/resize.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../Provider/initial_form_provider.dart';
import '../../Provider/selected_tripfilter_provider.dart';
import '../../Provider/trips_provider.dart';
import '../../const/constant.dart';
import '../../widgets/trips_card_widget.dart';
import 'mine_check_out_post_trip_detail_screen.dart';

class MineCheckOutPostTripsScreen extends ConsumerStatefulWidget {
  const MineCheckOutPostTripsScreen({super.key});

  @override
  ConsumerState<MineCheckOutPostTripsScreen> createState() =>
      _MineCheckOutPostTripsScreenState();
}

class _MineCheckOutPostTripsScreenState
    extends ConsumerState<MineCheckOutPostTripsScreen> {
  @override
  Widget build(BuildContext context) {
    String? material = 'Mineral';
    final formdata = ref.watch(initialFormProvider);

    formdata.when(
      data: (completeData) {
        material = completeData?.data?.material?.first ?? 'Mineral';
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    final filter = ref.watch(selectedTripTypeProvider);
    final trips = ref.watch(tripsProvider);
    List<TaskModel> displayTrips;
    filter == TripType.all
        ? displayTrips = trips
        : filter == TripType.minerals
            ? displayTrips =
                trips.where((trip) => trip.material == material).toList()
            : displayTrips =
                trips.where((trip) => trip.material != material).toList();

    return Screen(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Ongoing Trips',
                style: TextStyle(
                  color: Color(0xFF1E1E1E),
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          height: 350.h,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                for (var colorInfo in [
                                  {
                                    'color': Colors.red,
                                    'name': 'Material extraction completed'
                                  },
                                  {
                                    'color': Colors.green,
                                    'name': 'Stockpile Weighbridge completed'
                                  },
                                  {
                                    'color': Colors.blue,
                                    'name': 'Processing Plant Feeding completed'
                                  },
                                  {
                                    'color': Colors.yellow,
                                    'name': 'Processing Plant Product completed'
                                  },
                                  {
                                    'color': Colors.orange,
                                    'name': 'Dispatch Weighbridge completed'
                                  },
                                  {
                                    'color': Colors.purple,
                                    'name': 'Mine Check Out Post completed'
                                  },
                                ])
                                  Container(
                                    margin: EdgeInsets.all(17.h),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor:
                                              colorInfo['color'] as Color,
                                          radius: 12,
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          colorInfo['name'] as String,
                                          style: TextStyle(
                                            color: Color(0xFF1E1E1E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Icon(
                  Icons.filter_list,
                  color: Color(0xFF1E1E1E),
                ),
              ),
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
          // const SizedBox(
          //   height: 20,
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceAround,
          //   children: [
          //     Text(
          //       'Total Trips: ${trips.length}',
          //       style: const TextStyle(
          //         color: Color(0xFF1E1E1E),
          //         fontSize: 16,
          //         fontWeight: FontWeight.w600,
          //         height: 0,
          //       ),
          //     ),
          //     Row(
          //       children: [
          //         SvgPicture.asset('assets/icons/stone.svg',
          //             width: 20, height: 20),
          //         Text(
          //           ' ${trips.where((trip) => trip.material == material).length}',
          //           style: const TextStyle(
          //             color: Color(0xFF1E1E1E),
          //             fontSize: 16,
          //             fontWeight: FontWeight.w500,
          //             height: 0,
          //           ),
          //         ),
          //       ],
          //     ),
          //     Row(
          //       children: [
          //         SvgPicture.asset('assets/icons/waste.svg',
          //             width: 17, height: 17),
          //         Text(
          //           ' ${trips.where((trip) => trip.material != material).length}',
          //           style: const TextStyle(
          //             color: Color(0xFF1E1E1E),
          //             fontSize: 16,
          //             fontWeight: FontWeight.w500,
          //             height: 0,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ],
          // ),
          // const SizedBox(
          //   height: 20,
          // ),
          // for (final trip in displayTrips)
          //   Container(
          //       margin: const EdgeInsets.only(bottom: 15),
          //       child: GestureDetector(
          //           onTap: () {
          //             Navigator.push(
          //                 context,
          //                 MaterialPageRoute(
          //                     builder: (context) =>
          //                         MineCheckOutPostTripDetailScreen(
          //                           trip: trip,
          //                           completed: false,
          //                         )));
          //           },
          //           child: TripsCardWidget(
          //               trip: trip, showDestinationName: false))),
        ]);
  }
}
