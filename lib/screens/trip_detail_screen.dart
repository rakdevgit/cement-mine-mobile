import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oremetrics/models/task_model.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:oremetrics/widgets/trip_details_row.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen(
      {super.key, required this.trip, required this.completed});
  final TaskModel trip;
  final bool completed;
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ));
    return Screen(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Text(
            trip.dumperID ?? 'Trip Details',
            style: const TextStyle(
              color: Color(0xFF1E1E1E),
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: CircleAvatar(
                backgroundColor: completed ? Colors.green : Colors.orange,
                radius: 7,
              ),
            ),
          ],
        ),
        children: [
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Pit ID',
            value: trip.pitID ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Pit Bench Location',
            value: trip.pitBenchLocation ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Unit Loading ID',
            value: trip.loadingUnitID ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Loading Operator',
            value: trip.loadingOperator ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Material',
            value: trip.material ?? 'N/A',
          ),
          trip.subGrade == null
              ? Container()
              : const SizedBox(
                  height: 30,
                ),
          trip.subGrade == null
              ? Container()
              : TripDetailsRow(
                  title: 'Sub Grade',
                  value: trip.subGrade ?? 'N/A',
                ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Dumper ID',
            value: trip.dumperID ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Dumper Operator',
            value: trip.dumperOperator ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Loading Start Time',
            value: trip.loadingStartTime ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Loading End Time',
            value: trip.loadingEndTime ?? 'N/A',
          ),
          const SizedBox(
            height: 30,
          ),
          TripDetailsRow(
            title: 'Destination',
            value: trip.destination ?? 'N/A',
          )
        ]);
  }
}
