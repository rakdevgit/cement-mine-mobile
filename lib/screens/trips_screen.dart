import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/models/task_model.dart';
import 'package:oremetrics/screens/trip_detail_screen.dart';
import 'package:oremetrics/widgets/trips_filter_widget.dart';
import '../Provider/initial_form_provider.dart';
import '../Provider/selected_tripfilter_provider.dart';
import '../Provider/trips_provider.dart';
import '../const/constant.dart';
import '../widgets/page.dart';
import '../widgets/trips_card_widget.dart';

class TripsPage extends ConsumerStatefulWidget {
  const TripsPage({super.key});

  @override
  ConsumerState<TripsPage> createState() => _TripsPageState();
}

class _TripsPageState extends ConsumerState<TripsPage> {
  String? material = 'Mineral';
  @override
  Widget build(BuildContext context) {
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
          title: const Text(
            'Ongoing Trips',
            style: TextStyle(
              color: Color(0xFF1E1E1E),
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),
          bottom: AppBar(
            title: const TripsFilterWidget(),
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
          ),
        ),
        children: [
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'Total Trips: ${trips.length}',
                style: const TextStyle(
                  color: Color(0xFF1E1E1E),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 0,
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/stone.svg',
                      width: 20, height: 20),
                  Text(
                    ' ${trips.where((trip) => trip.material == material).length}',
                    style: const TextStyle(
                      color: Color(0xFF1E1E1E),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 0,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/waste.svg',
                      width: 17, height: 17),
                  Text(
                    ' ${trips.where((trip) => trip.material != material).length}',
                    style: const TextStyle(
                      color: Color(0xFF1E1E1E),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          for (final trip in displayTrips)
            Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TripDetailScreen(
                                    trip: trip,
                                    completed: false,
                                  )));
                    },
                    child: TripsCardWidget(trip: trip))),
        ]);
  }
}
