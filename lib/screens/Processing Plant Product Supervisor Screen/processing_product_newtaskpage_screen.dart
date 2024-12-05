import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/Provider/edit_mode_provider.dart';

import 'package:oremetrics/models/pre_feeding_data_model.dart';
import 'package:oremetrics/widgets/drop_down_widget.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../../Provider/completed_feeding_trip-Provider.dart';
import '../../Provider/feeding_task_provider.dart';
import '../../Provider/get_track_list_provider.dart';
import '../../Provider/lock_provider.dart';
import '../../Provider/pre_feeding_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../api/api.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';

class ProcessingProductNewTaskPage extends ConsumerStatefulWidget {
  const ProcessingProductNewTaskPage({super.key});

  @override
  ConsumerState<ProcessingProductNewTaskPage> createState() =>
      _ProcessingProductNewTaskPageState();
}

class _ProcessingProductNewTaskPageState
    extends ConsumerState<ProcessingProductNewTaskPage> {
  TextEditingController weightController = TextEditingController();
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  final FocusNode weightFocusNode = FocusNode();
  String requiredTime = '00:00:00';
  GetPreFeedingData? allPreFeedingData;
  String? tokenData;

  @override
  void dispose() {
    weightController.dispose();
    weightFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
  }

  Future<void> _loadLoginToken() async {
    final value = await AppSharedPrefrence.appSharedPrefrence.getToken();
    setState(() {
      tokenData = value;
      print("tyyyyyyyyyyyyyyyyyy $tokenData");
    });
    ref
        .read(
          feedingTaskFormProvider.notifier,
        )
        .setLoadingStartTime(
          dateFormat.format(DateTime.now()).toString(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final preFeedingDataList = ref.watch(getPreFeedingDataProvider(tokenData));
    final feedingTaskForm = ref.read(feedingTaskFormProvider);
    final locks = ref.watch(lockProvider);
    final editModeOn = ref.watch(editModeProvider);

    preFeedingDataList.when(
      data: (completeFeedingData) async {
        allPreFeedingData = completeFeedingData?.data;
        print(
            'allPreFeedingData=======()()()()()()()()====== $allPreFeedingData');
        setState(() {});
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    submitAddFeedingData() async {
      if (feedingTaskForm.plantId == null ||
          feedingTaskForm.dumper == null ||
          feedingTaskForm.dumperOperator == null ||
          feedingTaskForm.loading == null ||
          feedingTaskForm.minerals == null ||
          feedingTaskForm.plantId == null ||
          feedingTaskForm.stockpile == null) {
        notify(
          context: context,
          text: 'Please fill all required fields',
          color: primaryColor,
        );
        return;
      }
      if (weightController.text.isEmpty) {
        notify(
          context: context,
          text: 'input Remark',
          color: primaryColor,
        );
        return;
      }
      var api = ApiService();
      var response = await api.getStartFeedingTripData(
        weight: weightController.text,
        plantId: feedingTaskForm.plantId?.id ?? '',
        dumper: feedingTaskForm.dumper?.id ?? '',
        dumperOperator: feedingTaskForm.dumperOperator?.id ?? '',
        loading: feedingTaskForm.loading?.id ?? '',
        loadingOperator: feedingTaskForm.loadingOperator?.id ?? '',
        minerals: feedingTaskForm.minerals ?? '',
        startTime: feedingTaskForm.loadingStartTime ?? '',
        stockpile: feedingTaskForm.stockpile?.id ?? '',
        token: tokenData,
      );

      if (response?.message == 'All fields are required') {
        notify(
          context: context,
          text: response?.message ?? '',
          color: primaryColor,
        );
      } else {
        print('response?.message ${response?.message}');

        notify(
          context: context,
          text: response?.message ?? '',
          color: primaryColor,
        );
        weightController.clear();
        ref.refresh(
          getAllTrackListProvider(tokenData),
        );
        ref.refresh(
          getAllCompletedFeedingTripProvider(tokenData),
        );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setPlantId(
              PlantId(plantName: null, id: null),
            );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setStockpile(
              StockpileId(stockpileName: null, id: null),
            );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setLoadingUnit(
              Loading(unitId: null),
            );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setLoadingOperator(
              LoadingOperator(operatorName: null, id: null),
            );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setMinerals(
              '',
            );

        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setDumper(
              Dumper(dumperNumber: null, id: null),
            );
        ref
            .read(
              feedingTaskFormProvider.notifier,
            )
            .setDumperOperator(
              DumperOperator(operatorName: null, id: null),
            );
      }
      setState(() {});
    }

    bool notvalid() {
      if (weightController.text.trim().isEmpty) {
        return true;
      }
      return false;
    }

    return (Screen(
        floatingActionButton: SizedBox(
          width: 320.w,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              disabledBackgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: notvalid() ? null : submitAddFeedingData,
            child: const Text(
              'Start Trip >',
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
        children: [
          const SizedBox(height: 25),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'New Production Task',
                style: TextStyle(
                  color: Color(0xFF303030),
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  height: 0,
                ),
              ),
              Text(
                'Enter Following details',
                style: TextStyle(
                  color: Color(0xFF717171),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 0,
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          DropDownWidget(
              hint: "Plant ID",
              selectedItem: feedingTaskForm.plantId?.plantName,
              showSearchBox: true,
              options: allPreFeedingData?.plantId,
              isfixed: locks.plantIdFixed,
              itemAsString: (plantId) {
                if (plantId is String) {
                  return plantId;
                }
                return plantId.plantName ?? '';
              },
              onChanged: (value) {
                ref
                    .read(
                      feedingTaskFormProvider.notifier,
                    )
                    .setPlantId(value as PlantId);
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              hint: "Loading Unit ID",
              showSearchBox: true,
              selectedItem: feedingTaskForm.loading?.unitId,
              options: allPreFeedingData?.loading,
              isfixed: locks.loadingUnitisFixed,
              itemAsString: (loading) {
                if (loading is String) {
                  return loading;
                }
                return loading.unitId ?? '';
              },
              onChanged: (value) {
                ref
                    .read(
                      feedingTaskFormProvider.notifier,
                    )
                    .setLoadingUnit(value);
              }),
          const SizedBox(height: 25),
          DropDownWidget(
            hint: "Loading Operator",
            selectedItem: feedingTaskForm.loadingOperator?.operatorName,
            showSearchBox: true,
            options: allPreFeedingData?.loadingOperator,
            isfixed: locks.loadingOperatorisFixed,
            itemAsString: (loadingOperator) {
              if (loadingOperator is String) {
                return loadingOperator;
              }
              return loadingOperator.operatorName ?? '';
            },
            onChanged: (value) {
              ref
                  .read(
                    feedingTaskFormProvider.notifier,
                  )
                  .setLoadingOperator(value as LoadingOperator);
            },
          ),
          const SizedBox(height: 25),
          DropDownWidget(
            hint: "Material",
            showSearchBox: true,
            selectedItem: feedingTaskForm.minerals?.isEmpty ?? true
                ? null
                : feedingTaskForm.minerals,
            options: allPreFeedingData?.minerals?.map((e) => e).toList() ?? [],
            isfixed: locks.minerals,
            itemAsString: (minerals) {
              if (minerals is String) {
                return minerals;
              }
              return minerals ?? '';
            },
            onChanged: (value) {
              ref
                  .read(
                    feedingTaskFormProvider.notifier,
                  )
                  .setMinerals(value);
            },
          ),
          const SizedBox(height: 25),
          DropDownWidget(
              hint: "Truck Id",
              showSearchBox: true,
              selectedItem: feedingTaskForm.dumper?.dumperNumber,
              options: allPreFeedingData?.dumper,
              itemAsString: (dumper) {
                if (dumper is String) {
                  return dumper;
                }
                return dumper.dumperNumber ?? '';
              },
              onChanged: (value) {
                ref
                    .read(
                      feedingTaskFormProvider.notifier,
                    )
                    .setDumper(value);
              }),
          const SizedBox(height: 25),
          DropDownWidget(
              hint: "Truck Operator",
              showSearchBox: true,
              selectedItem: feedingTaskForm.dumperOperator?.operatorName,
              options: allPreFeedingData?.dumperOperator,
              itemAsString: (dumperOperator) {
                if (dumperOperator is String) {
                  return dumperOperator;
                }
                return dumperOperator.operatorName ?? '';
              },
              onChanged: (value) {
                ref
                    .read(feedingTaskFormProvider.notifier)
                    .setDumperOperator(value as DumperOperator);
                weightFocusNode.requestFocus();
              }),
          const SizedBox(height: 25),
          // SizedBox(
          //   height: 30.h,
          // ),
        ]));
  }
}
