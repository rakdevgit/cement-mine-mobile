import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/Provider/edit_mode_provider.dart';
import 'package:oremetrics/Provider/initial_form_provider.dart';
import 'package:oremetrics/Provider/trips_provider.dart';
import 'package:oremetrics/widgets/button_widget.dart';
import 'package:oremetrics/widgets/drop_down_widget.dart';
import 'package:oremetrics/widgets/text_field_widget.dart';
import 'package:oremetrics/widgets/timer_frame_widget.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../Provider/current_step_provider.dart';
import '../Provider/lock_provider.dart';
import '../Provider/task_form_provider.dart';
import '../const/constant.dart';
import '../data/dummy_data.dart';
// import '../models/initial_form_model.dart';
import '../widgets/page.dart';

class NewTaskPage extends ConsumerStatefulWidget {
  const NewTaskPage({super.key});

  @override
  ConsumerState<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends ConsumerState<NewTaskPage> {
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  final ScrollController _scrollController = ScrollController();
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  String requiredTime = '00:00:00';
  // List<Pit?> pit = [];
  // List<Loading?> loadingUnit = [];
  // List<Operator?> loadingOperator = [];
  // List<String?> material = [];
  // List<Dumper?> dumper = [];
  // List<Operator?> dumperOperator = [];
  // List<Destination?> destinationStockpile = [];
  // List<Destination?> destinationWaste = [];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final formdata = ref.watch(initialFormProvider);

    // formdata.when(
    //   data: (completeData) {
    //     pit = completeData?.data?.pits ?? [];
    //     loadingUnit = completeData?.data?.loading ?? [];
    //     loadingOperator = completeData?.data?.loadingOperator ?? [];
    //     material = completeData?.data?.material ?? [];
    //     dumper = completeData?.data?.dumper ?? [];
    //     dumperOperator = completeData?.data?.dumperOperator ?? [];
    //     destinationStockpile = completeData?.data?.destinationStockpile ?? [];
    //     destinationWaste = completeData?.data?.destinationWaste ?? [];

    //     return completeData;
    //   },
    //   loading: () => null,
    //   error: (error, stack) => null,
    // );
    final currentStep = ref.watch(currentStepProvider);
    final taskForm = ref.watch(taskFormProvider);
    final locks = ref.watch(lockProvider);
    final editModeOn = ref.watch(editModeProvider);
    return Screen(
        scrollController: _scrollController,
        physics: currentStep == 1 || editModeOn
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: LinearProgressIndicator(
            value: (currentStep - 1) * 0.32,
            minHeight: 5,
            backgroundColor: grey,
            valueColor: AlwaysStoppedAnimation(primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          bottom: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            shadowColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            actions: [
              currentStep == 1
                  ? Container()
                  : !editModeOn
                      ? IconButton(
                          onPressed: () {
                            _scrollController.jumpTo(0);
                            ref
                                .read(editModeProvider.notifier)
                                .toggleEditMode();
                          },
                          icon: Icon(
                            Icons.arrow_upward_rounded,
                            color: primaryColor,
                            size: 30,
                          ),
                        )
                      : IconButton(
                          onPressed: () {
                            scrollDown();
                            ref
                                .read(editModeProvider.notifier)
                                .toggleEditMode();
                          },
                          icon: Icon(
                            Icons.arrow_downward_rounded,
                            color: primaryColor,
                            size: 30,
                          ),
                        )
            ],
            title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'New Task',
                  style: TextStyle(
                    color: Color(0xFF303030),
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    height: 0,
                  ),
                ),
                Text(
                  'Enter Following details to create new report',
                  style: TextStyle(
                    color: Color(0xFF717171),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                )
              ],
            ),
          ),
        ),
        floatingActionButton: !editModeOn &&
                (taskForm.pitID != null &&
                    taskForm.pitBenchLocation != null &&
                    taskForm.loadingUnitID != null &&
                    taskForm.loadingOperator != null &&
                    taskForm.material != null &&
                    (taskForm.material == material[0]
                        ? taskForm.subGrade != null
                        : true) &&
                    taskForm.dumperID != null &&
                    taskForm.dumperOperator != null)
            ? ButtonWidget(
                onPressed: (currentStep == 1 &&
                        (taskForm.pitID == null ||
                            taskForm.pitBenchLocation == null ||
                            taskForm.loadingUnitID == null ||
                            taskForm.loadingOperator == null ||
                            taskForm.material == null ||
                            taskForm.dumperID == null ||
                            taskForm.dumperOperator == null))
                    ? null
                    : (currentStep == 4 && taskForm.destination == null)
                        ? null
                        : () {
                            if (currentStep == 4) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                    'Trip started Successfully',
                                  ),
                                  backgroundColor: primaryColor,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                              ref.invalidate(currentStepProvider);
                              ref
                                  .read(tripsProvider.notifier)
                                  .addTrip(taskForm);
                              ref.read(taskFormProvider.notifier).reset(ref);
                              _scrollController.jumpTo(0);
                            } else {
                              ref
                                  .read(currentStepProvider.notifier)
                                  .increment();
                              if (currentStep == 1) {
                                scrollDown();
                              }
                              if (currentStep == 2) {
                                ref
                                    .read(taskFormProvider.notifier)
                                    .setLoadingStartTime(dateFormat
                                        .format(DateTime.now())
                                        .toString());
                                _stopwatch.start();
                                _timer = Timer.periodic(
                                    const Duration(seconds: 1), (timer) {
                                  setState(() {});
                                });
                              }
                              if (currentStep == 3) {
                                ref
                                    .read(taskFormProvider.notifier)
                                    .setLoadingEndTime(dateFormat
                                        .format(DateTime.now())
                                        .toString());
                                requiredTime =
                                    '${_stopwatch.elapsed.inHours.toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0')}';
                                _stopwatch.stop();
                                _stopwatch.reset();
                                _timer!.cancel();
                              }
                            }
                          },
                color: currentStep == 3 ? const Color(0xFFDC143C) : null,
                text: currentStep == 1
                    ? 'Continue >'
                    : currentStep == 2
                        ? 'Start Loading'
                        : currentStep == 3
                            ? 'Stop loading'
                            : 'Start Trip >',
              )
            : null,
        children: [
          const SizedBox(height: 25),
          DropDownWidget(
              hint: "Pit ID",
              selectedItem: taskForm.pitID,
              options: pitId,
              isfixed: locks.pitIDisFixed,
              onChanged: (value) {
                ref.read(taskFormProvider.notifier).setPitID(value.toString());
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.pitBenchLocation,
              hint: "Pit Bench Location",
              options: pitBenchLocation,
              isfixed: locks.pitBenchLocationisFixed,
              onChanged: (value) {
                ref
                    .read(taskFormProvider.notifier)
                    .setPitBenchLocation(value.toString());
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.loadingUnitID,
              hint: "Loading Unit ID",
              options: loadingUnitId,
              isfixed: locks.loadingUnitIDisFixed,
              onChanged: (value) {
                ref
                    .read(taskFormProvider.notifier)
                    .setLoadingUnitID(value.toString());
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.loadingOperator,
              hint: "Loading Operator",
              options: loadingOperator,
              isfixed: locks.loadingOperatorisFixed,
              onChanged: (value) {
                ref
                    .read(taskFormProvider.notifier)
                    .setLoadingOperator(value.toString());
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.material,
              hint: "Material",
              options: editModeOn ? [] : material,
              onChanged: (value) {
                if (value.toString() != material[0]) {
                  ref.read(taskFormProvider.notifier).setSubGrade('null');
                }
                ref
                    .read(taskFormProvider.notifier)
                    .setMaterial(value.toString());
              }),
          taskForm.material == material[0]
              ? const SizedBox(height: 25)
              : Container(),
          taskForm.material == material[0]
              ? DropDownWidget(
                  hint: "Sub Grade",
                  options: editModeOn ? [] : subGrade,
                  selectedItem: taskForm.subGrade,
                  onChanged: (value) {
                    ref
                        .read(taskFormProvider.notifier)
                        .setSubGrade(value.toString());
                  })
              : Container(),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.dumperID,
              hint: "Dumper ID",
              options: dumperId,
              onChanged: (value) {
                ref
                    .read(taskFormProvider.notifier)
                    .setDumperID(value.toString());
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              selectedItem: taskForm.dumperOperator,
              hint: "Dumper Operator",
              options: dumperOperator,
              onChanged: (value) {
                ref
                    .read(taskFormProvider.notifier)
                    .setDumperOperator(value.toString());
              }),
          currentStep == 1 ? SizedBox(height: 110.h) : const SizedBox(),
          currentStep > 1 && !editModeOn
              ? ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 170),
                    currentStep > 2
                        ? TextFieldWidget(
                            hint: 'Loading Start Time',
                            text: taskForm.loadingStartTime.toString(),
                          )
                        : Container(),
                    currentStep > 2 ? const SizedBox(height: 25) : Container(),
                    currentStep > 3
                        ? TextFieldWidget(
                            hint: 'Loading End Time',
                            text: taskForm.loadingEndTime ?? '',
                          )
                        : Container(),
                    currentStep > 3 ? const SizedBox(height: 25) : Container(),
                    currentStep > 3
                        ? TextFieldWidget(
                            hint: 'Time Required', text: requiredTime)
                        : Container(),
                    currentStep > 3 ? const SizedBox(height: 25) : Container(),
                    currentStep > 3
                        ? DropDownWidget(
                            selectedItem: taskForm.destination,
                            hint: "Destination",
                            options: mineraldestination,
                            onChanged: (value) {
                              ref
                                  .read(taskFormProvider.notifier)
                                  .setDestination(value.toString());
                            })
                        : Container(),
                    currentStep < 4
                        ? TimerFrame(
                            text:
                                '${_stopwatch.elapsed.inHours.toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0')}',
                          )
                        : Container(),
                    const SizedBox(height: 1000),
                  ],
                )
              : Container()
        ]);
  }

  scrollDown() {
    final taskForm = ref.read(taskFormProvider);
    _scrollController.animateTo(
      taskForm.material == material[0] ? 745 : 670,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }

  calculateTimeRequired(String? loadingStartTime, String? loadingEndTime) {
    if (loadingStartTime == null || loadingEndTime == null) {
      return '';
    }
    final startTime = dateFormat.parse(loadingStartTime);
    final endTime = dateFormat.parse(loadingEndTime);
    final difference = endTime.difference(startTime);
    return '${difference.inHours.toString().padLeft(2, '0')}:${(difference.inMinutes % 60).toString().padLeft(2, '0')}:${(difference.inSeconds % 60).toString().padLeft(2, '0')}';
  }
}
