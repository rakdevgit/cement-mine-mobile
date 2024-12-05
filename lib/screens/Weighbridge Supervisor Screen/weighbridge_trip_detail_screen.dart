import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:oremetrics/models/task_model.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:oremetrics/widgets/trip_details_row.dart';
import 'package:resize/resize.dart';

import '../../const/constant.dart';

class StockpileWeighbridgeTripDetailScreen extends StatefulWidget {
  const StockpileWeighbridgeTripDetailScreen(
      {super.key, required this.trip, required this.completed});
  final TaskModel trip;
  final bool completed;

  @override
  State<StockpileWeighbridgeTripDetailScreen> createState() =>
      _StockpileWeighbridgeTripDetailScreenState();
}

class _StockpileWeighbridgeTripDetailScreenState
    extends State<StockpileWeighbridgeTripDetailScreen> {
  TextEditingController inputController = TextEditingController();
  bool obsecureText = true;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ));

    return SafeArea(
      child: Screen(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Text(
              widget.trip.dumper?.dumperNumber ?? 'Trip Details',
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
                  backgroundColor:
                      widget.completed ? Colors.green : Colors.orange,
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
              value: widget.trip.pit?.pitName ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Pit Bench Location',
              value: widget.trip.pitBenchLocation?.benchName ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Unit Loading ID',
              value: widget.trip.loadingUnit?.loadingUnit?.unitId ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Loading Operator',
              value: widget.trip.loadingOperator?.operatorName ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Material',
              value: widget.trip.material ?? 'N/A',
            ),
            widget.trip.subGrade == null
                ? Container()
                : const SizedBox(
                    height: 30,
                  ),
            widget.trip.subGrade == null
                ? Container()
                : TripDetailsRow(
                    title: 'Sub Grade',
                    value: widget.trip.subGrade ?? 'N/A',
                  ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Dumper ID',
              value: widget.trip.dumper?.dumperNumber ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Dumper Operator',
              value: widget.trip.dumperOperator?.operatorName ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Loading Start Time',
              value: widget.trip.loadingStartTime ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Loading End Time',
              value: widget.trip.loadingEndTime ?? 'N/A',
            ),
            const SizedBox(
              height: 30,
            ),
            TripDetailsRow(
              title: 'Destination',
              value: widget.trip.destination?.destinationName ?? 'N/A',
            ),
            const SizedBox(
              height: 28,
            ),
            Row(
              children: [
                TripDetailsRow(
                  title: 'Net Weight',
                ),
                Container(
                  width: 190.w,
                  child: TextField(
                    onChanged: (value) {
                      setState(() {});
                    },
                    controller: inputController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      filled: true,
                      isDense: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: 'Input Net Weight',
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 25.h),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                onPressed: () {
                  null;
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
          ]),
    );
  }
}
