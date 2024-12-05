import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../../Provider/go_back_provider.dart';
import '../../Provider/loading_provider.dart';
import '../../SharedPreference/shared_preference.dart';
import '../../api/api.dart';
import '../../const/constant.dart';
import '../../const/notify.dart';
import '../../const/resizing.dart';
import '../../widgets/dashboard_top.dart';
import '../../widgets/page.dart';
import 'weighbridge_shift_from.dart';

class WeighbridgeShiftDashboard extends ConsumerStatefulWidget {
  final bool? isLogedIn;
  const WeighbridgeShiftDashboard({super.key, this.isLogedIn});

  @override
  ConsumerState<WeighbridgeShiftDashboard> createState() =>
      _WeighbridgeShiftDashboardState();
}

class _WeighbridgeShiftDashboardState
    extends ConsumerState<WeighbridgeShiftDashboard> {
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    await AppSharedPrefrence.appSharedPrefrence
        .setWeighbridgeRole('Weighbridge Supervisor');
    String? role = await AppSharedPrefrence().getWeighbridgeRole();
    print('WeighbridgeRole: $role');
  }

  submitStartShift() async {
    // ref.read(isLoadingProvider.notifier).state = true;
    // var api = ApiService();
    // var response = await api.getWeighbridgeStartShift();
    // ref.read(isLoadingProvider.notifier).state = false;
    // if (response == null) {
    //   notify(
    //       text: 'Invalid Credentials',
    //       color: const Color.fromARGB(255, 124, 8, 0),
    //       context: context);
    // } else {
    //   print("response $response");

    //   await AppSharedPrefrence.appSharedPrefrence
    //       .setWeighbridgeStartShiftId(response.data?.id);
    //   AppSharedPrefrence.appSharedPrefrence
    //       .setWeighbridgeRole('Weighbridge Supervisor');

    // }

    // await AppSharedPrefrence.appSharedPrefrence
    //     .setWeighbridgeRole('Weighbridge Supervisor');

    Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (context) => const WeighbridgeShiftFrom()));
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () => goBackHandler.handleGoBack(context),
      child: SafeArea(
        child: Scaffold(
            body: Screen(
          // isLoading: isLoading,
          floatingActionButton: SizedBox(
            width: 320.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: submitStartShift,
              child: const Text(
                'Start Shift >',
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
            const SizedBox(height: 19),
           const DashboardTopWidget(isLogedIn: true),
            SizedBox(height: 170.0.h()),
            Center(
              child: Image.asset(
                'assets/images/dashboardImage.png',
                fit: BoxFit.contain,
                alignment: Alignment.center,
              ),
            ),
            SizedBox(height: 20.h),
            const Center(
                child: Text(
              "Please press ‘Start Shift’ button to start new shift",
              style: TextStyle(
                color: Color(0xFF1E1E1E),
                fontSize: 14,
                fontFamily: 'Lato',
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            )),
          ],
        )),
      ),
    );
  }
}
