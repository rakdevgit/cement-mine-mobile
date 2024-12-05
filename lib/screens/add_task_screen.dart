import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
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
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../Provider/api_provider.dart';
import '../Provider/current_step_provider.dart';
import '../Provider/feeding_task_provider.dart';
import '../Provider/get_all_dumpers_list_provider.dart';
import '../Provider/get_all_stockpile_dumper_provider.dart';
import '../Provider/get_trip_date_provider.dart';
import '../Provider/get_weighbridge_trip_by_date_provider.dart';
import '../Provider/lock_provider.dart';
import '../Provider/material_supervisord_dashboard_provider.dart';
import '../Provider/task_form_provider.dart';

import '../Provider/weighbridge_dashboard_data_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/appPrint.dart';
import '../const/constant.dart';
import '../const/notify.dart';
import '../models/initial_form_model.dart';
import '../widgets/page.dart';

class NewTaskPage extends ConsumerStatefulWidget {
  const NewTaskPage({super.key});

  @override
  ConsumerState<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends ConsumerState<NewTaskPage> {
  TextEditingController feedBackController = TextEditingController();
  InternetConnectionStatus? _connectionStatus;
  bool obsecureText = true;
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  final ScrollController _scrollController = ScrollController();
  final Stopwatch _stopwatch = Stopwatch();
  dynamic selectedDestinationItem;
  bool areDropdownsEnabled = true;
  Timer? _timer;
  String requiredTime = '00:00:00';
  String? destinationId = '';
  String? pit;
  List<Bench?>? pitBench = [];
  String? loadingUnit;
  List<Operator?> loadingOperator = [];
  List<String?> material = [];
  String? section;
  List<String?> subGrade = [];
  List<String?> moistureContent = [];
  List<Dumper?> dumper = [];
  List<Operator?> dumperOperator = [];
  List<Destination?> destinationStockpile = [];
  List<Destination?> destinationWaste = [];
  List<Plant?> plant = [];
  String? shiftName;
  String? tokenData;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
    init();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        ref.refresh(initialFormProvider);
      });
    });
  }

  void init() async {
    bool isConnected = await InternetConnectionChecker().hasConnection;

    if (mounted) {
      setState(() {
        _connectionStatus = isConnected
            ? InternetConnectionStatus.connected
            : InternetConnectionStatus.disconnected;
      });
    }

    InternetConnectionChecker().onStatusChange.listen((status) {
      final hasConnection = status == InternetConnectionStatus.connected;
      if (mounted) {
        setState(() {
          _connectionStatus = hasConnection
              ? InternetConnectionStatus.connected
              : InternetConnectionStatus.disconnected;
        });
      }

      if (!hasConnection) {
        notify(
          context: context,
          text: 'No Internet Connection',
          color: Colors.red,
        );
      }
    });
  }

  Future<void> _loadLoginToken() async {
    await AppSharedPrefrence.appSharedPrefrence.getToken().then((value) {
      setState(() {
        tokenData = value;
        // print("tyyyyyyyyyyyyyyyyyy $tokenData");
      });
    });
  }

  void startloading() async {
    final taskForm = ref.read(taskFormProvider);
    final api = ref.read(apiProvider);
    final response = await api.startLoading(
      pitId: pit ?? '',
      benchId: taskForm.pitBenchLocation?.id ?? '',
      loadingId: loadingUnit ?? '',
      loadingOperatorId: taskForm.loadingOperator?.id ?? '',
      material: taskForm.material ?? '',
      dumperId: taskForm.dumper?.id ?? '',
      dumperOperatorId: taskForm.dumperOperator?.id ?? '',
      startTime: taskForm.loadingStartTime ?? '',
      section: section ?? '',
      moistureContent: taskForm.moistureContent ?? '',
      subGrade: taskForm.subGrade ?? '',
      shift: shiftName ?? '',
      token: tokenData,
    );

    if (response != null) {
      appPrint('response $response');
      ref.read(taskFormProvider.notifier).setId(response);

      // ref.refresh(initialFormProvider);

      setState(() {
        areDropdownsEnabled = false;
      });
      return;
    } else {
      print("response+++++++++++++++++++++ $response");
    }
  }

  void endLoading() async {
    final taskForm = ref.read(taskFormProvider);
    final api = ref.read(apiProvider);
    await api.endLoading(
      tripId: taskForm.id ?? '',
      endTime: taskForm.loadingEndTime ?? '',
      token: tokenData,
    );

    // ref.refresh(getAllMaterialSupervisordDashboardProvider);
    // ref.refresh(initialFormProvider);
    // ref.refresh(getAllMaterialSupervisordDashboardProvider);
    // ref.refresh(taskFormProvider);
    // ref.refresh(getAllTripByDateProvider(tokenData));
  }

  void createTrip() async {
    final taskForm = ref.read(taskFormProvider);
    final api = ref.read(apiProvider);
    await api.createTrip(
      tripId: taskForm.id ?? '',
      // destinationId: destinationId ?? '',
      destinationId: taskForm.destination?.id ?? '',
      feedBack: feedBackController.text,
      token: tokenData,
    );

    // ref.refresh(initialFormProvider);
    // ref.refresh(getAllMaterialSupervisordDashboardProvider);
    // ref.refresh(taskFormProvider);
    // ref.refresh(getAllTripByDateProvider(tokenData));

    ref.refresh(getAllWeighbridgeTripByDateProvider);
    ref.refresh(getAllDumpersListProvider);
    if (mounted) {
      setState(() {});
    }

    setState(() {
      areDropdownsEnabled = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final formdata = ref.watch(initialFormProvider);

    formdata.when(
      data: (completeShiftData) async {
        pit = completeShiftData?.data?.shiftData?.pit?.id ?? '';
        pitBench = completeShiftData?.data?.bench ?? [];
        loadingUnit = completeShiftData?.data?.shiftData?.loadingUnit?.id ?? '';
        loadingOperator = completeShiftData?.data?.loadingOperator ?? [];
        material = completeShiftData?.data?.material ?? [];
        subGrade = completeShiftData?.data?.subGrade ?? [];
        dumper = completeShiftData?.data?.dumper ?? [];
        dumperOperator = completeShiftData?.data?.dumperOperator ?? [];
        destinationStockpile =
            completeShiftData?.data?.destinationStockpile ?? [];
        destinationWaste = completeShiftData?.data?.destinationWaste ?? [];
        plant = completeShiftData?.data?.plants ?? [];
        section = completeShiftData?.data?.shiftData?.section ?? '';
        moistureContent = completeShiftData?.data?.moistureContent ?? [];
        shiftName = completeShiftData?.data!.shiftData?.shiftName ?? '';

        return completeShiftData;
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    // formdata.when(
    //   data: (completeData) {
    //     pit = completeData?.data?.shiftData?.pit?.pitName ?? '';
    //     pitBench = completeData?.data?.bench ?? [];
    //     loadingUnit = completeData?.data?.shiftData?.loadingUnit?.unitId ?? '';
    //     loadingOperator = completeData?.data?.loadingOperator ?? [];
    //     material = completeData?.data?.material ?? [];
    //     subGrade = completeData?.data?.subGrade ?? [];
    //     dumper = completeData?.data?.dumper ?? [];
    //     dumperOperator = completeData?.data?.dumperOperator ?? [];
    //     destinationStockpile = completeData?.data?.destinationStockpile ?? [];
    //     destinationWaste = completeData?.data?.destinationWaste ?? [];
    //     section = completeData?.data?.shiftData?.section ?? '';
    //     moistureContent = completeData?.data?.moistureContent ?? [];

    //     print('Pit: $pit');
    //     print('Pit Bench: $pitBench');
    //     print('Loading Unit: $loadingUnit');
    //     print('Loading Operator: $loadingOperator');
    //     print('Material: $material');
    //     print('Sub Grade: $subGrade');
    //     print('Dumper: $dumper');
    //     print('Dumper Operator: $dumperOperator');
    //     print('Destination Stockpile: $destinationStockpile');
    //     print('Destination Waste: $destinationWaste');
    //     print('Section: $section');
    //     print('Moisture Content: $moistureContent');
    //     print('============: $completeData');

    //     return completeData;
    //   },
    //   loading: () => null,
    //   error: (error, stack) {
    //     print(error);
    //   },
    // );

    final currentStep = ref.watch(currentStepProvider);
    final taskForm = ref.watch(taskFormProvider);
    final locks = ref.watch(lockProvider);
    final editModeOn = ref.watch(editModeProvider);
    final feedingTaskForm = ref.read(feedingTaskFormProvider);

    return SafeArea(
      child: Screen(
          scrollController: _scrollController,
          physics: currentStep == 1 || editModeOn
              ? const BouncingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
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
              automaticallyImplyLeading: false,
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
                              // ref.read(taskFormProvider.notifier);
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
                              // ref.read(taskFormProvider.notifier);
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
          // floatingActionButton: !editModeOn &&
          //         (taskForm.pitBenchLocation != null &&
          //             taskForm.loadingOperator != null &&
          //             taskForm.material != null &&
          //             (taskForm.material == material[0]
          //                 ? taskForm.subGrade != null
          //                 : true) &&
          //             taskForm.dumper != null &&
          //             taskForm.dumperOperator != null)
          //     ? ButtonWidget(
          //         onPressed: (currentStep == 1 &&
          //                 (taskForm.pitBenchLocation == null ||
          //                     taskForm.loadingOperator == null ||
          //                     taskForm.material == null ||
          //                     taskForm.dumper == null ||
          //                     taskForm.dumperOperator == null) &&
          //                 _connectionStatus == InternetConnectionStatus.connected)
          //             ? null
          //             : (currentStep == 4 && taskForm.destination == null)
          //                 ? null
          //                 : () {
          //                     if (currentStep == 4) {
          //                       createTrip();
          //                       ref.refresh(getAllTripByDateProvider);
          //                       ref.refresh(initialFormProvider);
          //                       feedBackController.clear();
          //                       ref.invalidate(currentStepProvider);
          //                       ref
          //                           .read(tripsProvider.notifier)
          //                           .addTrip(taskForm);
          //                       ref.read(taskFormProvider.notifier).reset(ref);
          //                       _scrollController.jumpTo(0);

          //                       notify(
          //                         context: context,
          //                         text: 'Trip started Successfully',
          //                         color: primaryColor,
          //                       );
          //                     } else {
          //                       ref
          //                           .read(currentStepProvider.notifier)
          //                           .increment();
          //                       // if (currentStep == 1) {
          //                       //   scrollDown();
          //                       // }
          //                       if (currentStep == 1 &&
          //                           _connectionStatus ==
          //                               InternetConnectionStatus.connected) {
          //                         scrollDown();
          //                       } else {
          //                         notify(
          //                           context: context,
          //                           text: 'No Internet Connection',
          //                           color: Colors.red,
          //                         );
          //                         return;
          //                       }
          //                       if (currentStep == 2) {
          //                         ref
          //                             .read(taskFormProvider.notifier)
          //                             .setLoadingStartTime(dateFormat
          //                                 .format(DateTime.now())
          //                                 .toString());
          //                         startloading();
          //                         _stopwatch.start();
          //                         _timer = Timer.periodic(
          //                             const Duration(seconds: 1), (timer) {
          //                           setState(() {});
          //                         });
          //                         notify(
          //                           context: context,
          //                           text: 'Loading Started successfully',
          //                           color: primaryColor,
          //                         );
          //                       }
          //                       if (currentStep == 3) {
          //                         ref
          //                             .read(taskFormProvider.notifier)
          //                             .setLoadingEndTime(dateFormat
          //                                 .format(DateTime.now())
          //                                 .toString());
          //                         endLoading();
          //                         requiredTime =
          //                             '${_stopwatch.elapsed.inHours.toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0')}';
          //                         _stopwatch.stop();
          //                         _stopwatch.reset();
          //                         _timer!.cancel();
          //                         notify(
          //                           context: context,
          //                           text: 'Stop Loading successfully',
          //                           color: primaryColor,
          //                         );
          //                       }
          //                     }
          //                   },
          //         color: currentStep == 3 ? const Color(0xFFDC143C) : null,
          //         text: currentStep == 1
          //             ? 'Continue >'
          //             : currentStep == 2
          //                 ? 'Start Loading'
          //                 : currentStep == 3
          //                     ? 'Stop loading'
          //                     : 'Start Trip >',
          //       )
          //     : null,

          floatingActionButton: !editModeOn &&
                  (taskForm.pitBenchLocation != null &&
                      taskForm.loadingOperator != null &&
                      taskForm.material != null &&
                      (taskForm.material == material[0]
                          ? taskForm.subGrade != null
                          : true) &&
                      taskForm.dumper != null &&
                      taskForm.dumperOperator != null)
              ? ButtonWidget(
                  onPressed: (currentStep == 1 &&
                          (taskForm.pitBenchLocation == null ||
                              taskForm.loadingOperator == null ||
                              taskForm.material == null ||
                              taskForm.dumper == null ||
                              taskForm.dumperOperator == null))
                      ? null
                      : (currentStep == 4 &&
                              (taskForm.destination == null &&
                                  taskForm.plant == null))
                          ? null
                          : () {
                              if (_connectionStatus ==
                                  InternetConnectionStatus.disconnected) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('No Internet Connection'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              if (currentStep == 4) {
                                createTrip();
                                ref.refresh(initialFormProvider);
                                ref.refresh(getAllTripByDateProvider);
                                ref.refresh(
                                    getAllMaterialSupervisordDashboardProvider);
                                ref.refresh(getAllDumpersListProvider);
                                ref.refresh(getWeighbridgeDashboardProvider);
                                ref.refresh(getAllStockpileDumpersListProvider);
                                feedBackController.clear();
                                ref.invalidate(currentStepProvider);
                                ref
                                    .read(tripsProvider.notifier)
                                    .addTrip(taskForm);
                                ref.read(taskFormProvider.notifier).reset(ref);
                                _scrollController.jumpTo(0);

                                notify(
                                  context: context,
                                  text: 'Trip started Successfully',
                                  color: primaryColor,
                                );
                              } else {
                                ref
                                    .read(currentStepProvider.notifier)
                                    .increment();
                                if (currentStep == 1 &&
                                    _connectionStatus ==
                                        InternetConnectionStatus.connected) {
                                  // ref.read(taskFormProvider.notifier);
                                  scrollDown();
                                } else if (_connectionStatus ==
                                    InternetConnectionStatus.disconnected) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('No Internet Connection'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                if (currentStep == 2) {
                                  ref
                                      .read(taskFormProvider.notifier)
                                      .setLoadingStartTime(dateFormat
                                          .format(DateTime.now())
                                          .toString());
                                  startloading();
                                  _stopwatch.start();
                                  _timer = Timer.periodic(
                                      const Duration(seconds: 1), (timer) {
                                    setState(() {});
                                  });
                                  notify(
                                    context: context,
                                    text: 'Loading Started successfully',
                                    color: primaryColor,
                                  );
                                }
                                if (currentStep == 3) {
                                  ref
                                      .read(taskFormProvider.notifier)
                                      .setLoadingEndTime(dateFormat
                                          .format(DateTime.now())
                                          .toString());
                                  endLoading();
                                  requiredTime =
                                      '${_stopwatch.elapsed.inHours.toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inMinutes % 60).toString().padLeft(2, '0')}:${(_stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0')}';
                                  _stopwatch.stop();
                                  _stopwatch.reset();
                                  _timer!.cancel();
                                  notify(
                                    context: context,
                                    text: 'Stop Loading successfully',
                                    color: primaryColor,
                                  );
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

            // DropDownWidget(
            //   enabled: ref.watch(
            //         lockProvider.select((value) => value.pitisFixed),
            //       ) ||
            //       areDropdownsEnabled,
            //   hint: "Pit ID",
            //   showSearchBox: true,
            //   selectedItem: taskForm.pit?.pitName ?? 'Default Pit Name',
            //   isfixed: locks.pitisFixed,
            //   itemAsString: (pit) {
            //     if (pit is String) {
            //       return pit;
            //     }
            //     return pit.pitName ?? '';
            //   },
            //   onChanged: (value) {
            //     ref.read(taskFormProvider.notifier).setpit(value as Pit);
            //     ref
            //         .read(taskFormProvider.notifier)
            //         .setPitBenchLocation(Bench(benchName: 'null'));
            //   },
            // ),

            TextFieldWidget(
              hint: 'Pit ID',
              text1: formdata.value?.data?.shiftData?.pit?.pitName,
              isFixed: true,
              isVisile: true,
            ),

            const SizedBox(height: 25),

            // DropDownWidget(
            //     hint: "Section",
            //     enabled: ref.watch(
            //           lockProvider.select((value) => value.sectionFixed),
            //         ) ||
            //         areDropdownsEnabled,
            //     showSearchBox: true,
            //     selectedItem: taskForm.section,
            //     isfixed: locks.sectionFixed,
            //     options: editModeOn ? [] : section,
            //     onChanged: (value) {
            //       if (value.toString() != section[0]) {
            //         ref.read(taskFormProvider.notifier).setSection('null');
            //       }
            //       ref
            //           .read(taskFormProvider.notifier)
            //           .setSection(value.toString());
            //     }),

            TextFieldWidget(
              hint: 'Section',
              text1: formdata.value?.data?.shiftData?.section,
              isFixed: true,
              isVisile: true,
            ),

            const SizedBox(height: 25),

            TextFieldWidget(
              hint: 'Loading unit ID',
              text1: formdata.value?.data?.shiftData?.loadingUnit?.unitId ?? '',
              isFixed: true,
              isVisile: true,
            ),

            const SizedBox(height: 25),

            // DropDownWidget(
            //     enabled: ref.watch(
            //           lockProvider.select((value) => value.loadingUnitisFixed),
            //         ) ||
            //         areDropdownsEnabled,
            //     showSearchBox: true,
            //     selectedItem: taskForm.loadingUnit?.loadingUnit?.unitId,
            //     hint: "Loading Unit ID",
            //     options: ,
            //     itemAsString: (loadingUnit) {
            //       if (loadingUnit is String) {
            //         return loadingUnit;
            //       }
            //       return loadingUnit.unitId ?? '';
            //     },
            //     isfixed: locks.loadingUnitisFixed,
            //     onChanged: (value) {
            //       ref.read(taskFormProvider.notifier).setloadingUnit(value);
            //     }),

            DropDownWidget(
              enabled: ref.watch(
                    lockProvider
                        .select((value) => value.pitBenchLocationisFixed),
                  ) ||
                  areDropdownsEnabled,
              showSearchBox: true,
              selectedItem: taskForm.pitBenchLocation?.benchName,
              hint: "Pit Bench Location",
              options: pitBench,
              itemAsString: (pitBench) {
                if (pitBench is String) {
                  return pitBench;
                }
                return pitBench.benchName ?? '';
              },
              isfixed: locks.pitBenchLocationisFixed,
              onChanged: (value) {
                // Print the selected value
                print('Selected Pit Bench Location: $value');
                ref.read(taskFormProvider.notifier).setPitBenchLocation(value);
              },
            ),

            const SizedBox(height: 25),

            DropDownWidget(
                enabled: ref.watch(
                      lockProvider
                          .select((value) => value.loadingOperatorisFixed),
                    ) ||
                    areDropdownsEnabled,
                showSearchBox: true,
                selectedItem: taskForm.loadingOperator?.operatorName,
                hint: "Loading Operator",
                options: loadingOperator,
                itemAsString: (loadingOperator) {
                  if (loadingOperator is String) {
                    return loadingOperator;
                  }
                  return loadingOperator.operatorName ?? '';
                },
                isfixed: locks.loadingOperatorisFixed,
                onChanged: (value) {
                  ref.read(taskFormProvider.notifier).setLoadingOperator(value);
                }),

            const SizedBox(height: 25),

            DropDownWidget(
                enabled: ref.watch(
                      lockProvider.select((value) => value.moistureContent),
                    ) ||
                    areDropdownsEnabled,
                hint: "Moisture Content",
                showSearchBox: true,
                selectedItem: taskForm.moistureContent,
                isfixed: locks.moistureContent,
                options: moistureContent,
                onChanged: (value) {
                  if (value.toString() != moistureContent[0]) {
                    ref
                        .read(taskFormProvider.notifier)
                        .setMoistureContent('null');
                  }
                  ref
                      .read(taskFormProvider.notifier)
                      .setMoistureContent(value.toString());
                }),
            const SizedBox(height: 25),

            DropDownWidget(
                enabled: ref.watch(
                      lockProvider.select((value) => value.minerals),
                    ) ||
                    areDropdownsEnabled,
                showSearchBox: true,
                selectedItem: taskForm.material,
                hint: "Material",
                options: material,
                onChanged: (value) {
                  if (value.toString() != material[0]) {
                    ref.read(taskFormProvider.notifier).setSubGrade('null');
                  }
                  ref
                      .read(taskFormProvider.notifier)
                      .setMaterial(value.toString());
                }),
            taskForm.material != null && taskForm.material == material[0]
                ? const SizedBox(height: 25)
                : Container(),
            taskForm.material != null && taskForm.material == material[0]
                ? DropDownWidget(
                    enabled: ref.watch(
                          lockProvider.select((value) => value.minerals),
                        ) ||
                        areDropdownsEnabled,
                    showSearchBox: true,
                    hint: "Sub Grade",
                    options: subGrade,
                    selectedItem: taskForm.subGrade,
                    onChanged: (value) {
                      ref
                          .read(taskFormProvider.notifier)
                          .setSubGrade(value.toString());
                    })
                : Container(),
            const SizedBox(height: 25),

            DropDownWidget(
                enabled: ref.watch(
                      lockProvider.select((value) => value.dumper),
                    ) ||
                    areDropdownsEnabled,
                showSearchBox: true,
                selectedItem: taskForm.dumper?.dumperNumber,
                hint: "Dumper ID",
                options: dumper,
                itemAsString: (dumper) {
                  if (dumper is String) {
                    return dumper;
                  }
                  return dumper.dumperNumber ?? '';
                },
                onChanged: (value) {
                  ref.read(taskFormProvider.notifier).setdumper(value);
                }),

            const SizedBox(height: 25),

            DropDownWidget(
                enabled: ref.watch(
                      lockProvider.select((value) => value.dumper),
                    ) ||
                    areDropdownsEnabled,
                showSearchBox: true,
                selectedItem: taskForm.dumperOperator?.operatorName,
                hint: "Dumper Operator",
                options: dumperOperator,
                itemAsString: (dumperOperator) {
                  if (dumperOperator is String) {
                    return dumperOperator;
                  }
                  return dumperOperator.operatorName ?? '';
                },
                onChanged: (value) {
                  ref.read(taskFormProvider.notifier).setDumperOperator(value);
                }),
            currentStep == 1 ? SizedBox(height: 110.h) : const SizedBox(),
            currentStep > 1 && !editModeOn
                ? ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 30),
                      currentStep > 2
                          ? TextFieldWidget(
                              hint: 'Loading Start Time',
                              text1: taskForm.loadingStartTime ?? '',
                            )
                          : Container(),
                      currentStep > 2
                          ? const SizedBox(height: 25)
                          : Container(),
                      currentStep > 3
                          ? TextFieldWidget(
                              hint: 'Loading End Time',
                              text1: taskForm.loadingEndTime ?? '',
                            )
                          : Container(),
                      currentStep > 3
                          ? const SizedBox(height: 25)
                          : Container(),
                      currentStep > 3
                          ? TextFieldWidget(
                              hint: 'Time Required', text1: requiredTime)
                          : Container(),
                      currentStep > 3
                          ? const SizedBox(height: 25)
                          : Container(),
                      currentStep > 3
                          ? Column(
                              children: [
                                // DropDownWidget(
                                //   // selectedItem: selectedDestinationItem is Plant
                                //   //     ? (selectedDestinationItem as Plant)
                                //   //         .plantName
                                //   //     : selectedDestinationItem is Destination
                                //   //         ? (selectedDestinationItem
                                //   //                 as Destination)
                                //   //             .destinationName
                                //   //         : null,
                                //   showSearchBox: true,
                                //   selectedItem: selectedDestinationItem is Plant
                                //       ? (selectedDestinationItem as Plant)
                                //           .plantName
                                //       : selectedDestinationItem is Destination
                                //           ? (selectedDestinationItem
                                //                   as Destination)
                                //               .destinationName
                                //           : null,
                                //   hint: "Destination",
                                //   options: taskForm.material == material[0]
                                //       ? [
                                //           ...destinationStockpile.where((item) =>
                                //               item != null &&
                                //               (item.destinationName
                                //                       ?.trim()
                                //                       .isNotEmpty ==
                                //                   true)),
                                //           ...plant.where((item) =>
                                //               item != null &&
                                //               (item.plantName
                                //                       ?.trim()
                                //                       .isNotEmpty ==
                                //                   true)),
                                //         ]
                                //       : destinationWaste,
                                //   itemAsString: (item) {
                                //     if (item is Destination) {
                                //       return item.destinationName ?? '';
                                //     } else if (item is Plant) {
                                //       return item.plantName ?? '';
                                //     }
                                //     print('Item type: ${item.runtimeType}');
                                //     return '';
                                //   },
                                //   onChanged: (value) {
                                //     // setState(() {
                                //     //   selectedDestinationItem = value;
                                //     // });

                                //     if (value is Destination) {
                                //       ref
                                //           .read(taskFormProvider.notifier)
                                //           .setDestination(value);
                                //     } else if (value is Plant) {
                                //       ref
                                //           .read(taskFormProvider.notifier)
                                //           .setPlant(value);
                                //     }
                                //     setState(() {
                                //       destinationId =
                                //           value is Plant ? value.id : value.id;
                                //       value is Destination ? value.id : value.id;
                                //     });
                                //     print(
                                //         'Selected Destination ID: $destinationId');
                                //   },
                                // ),

                                // DropDownWidget(
                                //   showSearchBox: true,
                                //   // selectedItem: taskForm.destination?.destinationName,
                                //   hint: "Destination",
                                //   options: taskForm.material == material[0]
                                //       ? destinationStockpile
                                //       : destinationWaste,
                                //   itemAsString: (destination) {
                                //     if (destination is String) {
                                //       return destination;
                                //     }
                                //     return destination.destinationName ?? '';
                                //   },
                                //   onChanged: (value) {
                                //     ref
                                //         .read(taskFormProvider.notifier)
                                //         .setDestination(value);
                                //     print(
                                //         'Selected Destination: ${value is String ? value : value.destinationName}');
                                //   },
                                // ),
                                // DropDownWidget(
                                //   showSearchBox: true,
                                //   // selectedItem: taskForm.destination?.destinationName,
                                //   hint: "Destination",
                                //   options: taskForm.material == material[0]
                                //       ? destinationStockpile
                                //       : destinationWaste,
                                //   itemAsString: (item) {
                                //     if (item is String) {
                                //       return item;
                                //     } else if (item.destinationName != null) {
                                //       // Handle destination
                                //       return item.destinationName ?? '';
                                //     } else if (item.plantName != null) {
                                //       // Handle plant
                                //       return item.plantName ?? '';
                                //     }
                                //     return '';
                                //   },
                                //   onChanged: (value) {
                                //     ref
                                //         .read(taskFormProvider.notifier)
                                //         .setDestination(value);
                                //     print(
                                //         'Selected: ${value is String ? value : (value.destinationName ?? value.plantName)}');
                                //   },
                                // ),
                                DropDownWidget(
                                  showSearchBox: true,
                                  // selectedItem: taskForm.destination?.destinationName,
                                  hint: "Destination",
                                  options: taskForm.material == material[0]
                                      ? destinationStockpile
                                      : destinationWaste,
                                  itemAsString: (destination) {
                                    if (destination is String) {
                                      return destination;
                                    }
                                    return destination.destinationName ?? '';
                                  },
                                  onChanged: (value) {
                                    ref
                                        .read(taskFormProvider.notifier)
                                        .setDestination(value);
                                  },
                                ),

                                const SizedBox(height: 25),

                                Container(
                                  width: 323.w,
                                  child: TextField(
                                    onChanged: (value) {
                                      setState(() {
                                        feedBackController.text = value;
                                      });
                                    },
                                    controller: feedBackController,
                                    // keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      filled: true,
                                      isDense: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      hintText: 'Input Remark',
                                    ),
                                  ),
                                ),
                              ],
                            )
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
          ]),
    );
  }

  scrollDown() {
    final taskForm = ref.read(taskFormProvider);
    _scrollController.animateTo(
      taskForm.material == material[0] ? 760 : 670,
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
