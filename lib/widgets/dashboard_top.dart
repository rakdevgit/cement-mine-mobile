import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../Provider/material_supervisord_dashboard_provider.dart';
import '../Provider/stockpile_dashboard_data_provider.dart';
import '../Provider/weighbridge_dashboard_data_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/constant.dart';
import '../const/resizing.dart';
import '../models/MaterialSupervisordDashboardModel.dart';
import '../screens/profile_screen.dart';

class DashboardTopWidget extends ConsumerStatefulWidget {
  final bool? isLogedIn;
  const DashboardTopWidget({super.key, this.isLogedIn});

  @override
  ConsumerState<DashboardTopWidget> createState() => _DashboardTopWidgetState();
}

class _DashboardTopWidgetState extends ConsumerState<DashboardTopWidget> {
  // MaterialSupervisordDashboardData? materialSupervisordDashboardData;
  DateFormat dateFormat = DateFormat("dd/MM/yyyy, hh:mma");
  String? supervisorName;
  final loadingProvider = StateProvider<bool>((ref) => false);

  Stream<String> getCurrentTime() async* {
    while (true) {
      await Future.delayed(Duration(seconds: 1));
      yield dateFormat.format(DateTime.now()).toString();
    }
  }

  // String _extractTime(String dateTimeString) {
  //   if (dateTimeString == null || dateTimeString.isEmpty) {
  //     return '0';
  //   }

  //   try {
  //     List<String> parts = dateTimeString.split(' ');
  //     if (parts.length >= 2) {
  //       return '${parts[parts.length - 2]} ${parts[parts.length - 1]}';
  //     }
  //     return '0';
  //   } catch (e) {
  //     return '0';
  //   }
  // }

  Future<String?> getSupervisorName() async {
    return await AppSharedPrefrence().getSupervisorName();
  }

  @override
  void initState() {
    super.initState();
    getSupervisorName().then((value) {
      setState(() {
        supervisorName = value;
        print('supervisorName $supervisorName');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    // final getMaterialSupervisordDashboard =
    //     ref.watch(getAllMaterialSupervisordDashboardProvider);

    // getMaterialSupervisordDashboard.when(
    //   data: (completeDumpersData) async {
    //     materialSupervisordDashboardData = completeDumpersData?.data;
    //     appPrint(
    //         'materialSupervisordDashboardData ${materialSupervisordDashboardData}');
    //   },
    //   loading: () => null,
    //   error: (error, stack) {
    //     print(error);
    //   },
    // );

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                widget.isLogedIn == true
                    ? Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(
                            isLogedIn: true,
                          ),
                        ),
                      )
                    : null;
              },
              child: Container(
                height: 38.0.h(),
                width: 38.0.w(),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/dp.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // if (isLogedIn == true)
            SizedBox(width: 5.0.w()),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text(
                  'Hello',
                  style: TextStyle(
                    color: Color(0xFFA4A4A4),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
                // const SizedBox(height: 6),
                const SizedBox(height: 2),
                Text(
                  // '${dashboardListData?.supervisor ?? ''} ${dashboardWeighbridgeListData?.supervisor ?? ''} ${materialSupervisordDashboardData?.supervisor ?? ''}',
                  supervisorName ?? '',
                  style: const TextStyle(
                    color: Color(0xFF303030),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                )
              ],
            ),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  iconSize: 25,
                  icon: const Icon(Icons.sync),
                  onPressed: () async {
                    ref.read(loadingProvider.notifier).state = true;
                    await ref
                        .refresh(getAllMaterialSupervisordDashboardProvider);
                    await ref.refresh(getWeighbridgeDashboardProvider);
                    await ref.refresh(getStockpileDashboardProvider);
                    ref.read(loadingProvider.notifier).state = false;
                  },
                  color: primaryColor,
                ),
                SizedBox(
                  width: 78.0.w(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Text(
                      //   // materialSupervisordDashboardData?.shift ?? '',
                      //   '${dashboardListData?.shift ?? ''} ${dashboardWeighbridgeListData?.shift ?? ''} ${materialSupervisordDashboardData?.shift ?? ''}',
                      //   style: const TextStyle(
                      //     color: Color(0xFFA4A4A4),
                      //     fontSize: 14,
                      //     fontWeight: FontWeight.w400,
                      //     height: 0,
                      //   ),
                      // ),
                      // const SizedBox(height: 6),
                      // Text(
                      //   dateFormat.format(DateTime.now()).toString(),
                      //   style: const TextStyle(
                      //     color: Color(0xFF565555),
                      //     fontSize: 13,
                      //     fontWeight: FontWeight.w500,
                      //     height: 0,
                      //   ),
                      // ),
                      StreamBuilder<String>(
                        stream: getCurrentTime(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Text(
                              'Loading...',
                              style: const TextStyle(
                                color: Color(0xFF565555),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                height: 0,
                              ),
                            );
                          } else if (snapshot.hasError) {
                            return Text(
                              'Error: ${snapshot.error}',
                              style: const TextStyle(
                                color: Color(0xFF565555),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                height: 0,
                              ),
                            );
                          } else {
                            return Text(
                              snapshot.data ?? '',
                              style: const TextStyle(
                                color: Color(0xFF565555),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                height: 0,
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
