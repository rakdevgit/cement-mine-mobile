import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:resize/resize.dart';

import '../../Provider/go_back_provider.dart';
import '../../Provider/loading_provider.dart';
import '../../const/constant.dart';
import '../../const/resizing.dart';
import '../../widgets/dashboard_top.dart';
import '../../widgets/page.dart';
import 'shift_form_feeding.dart';

class PlantFeedingShiftDashboard extends ConsumerStatefulWidget {
  final bool? isLogedIn;
  const PlantFeedingShiftDashboard({super.key, this.isLogedIn});

  @override
  ConsumerState<PlantFeedingShiftDashboard> createState() =>
      _PlantFeedingShiftDashboardState();
}

class _PlantFeedingShiftDashboardState
    extends ConsumerState<PlantFeedingShiftDashboard>
    with SingleTickerProviderStateMixin {
  submitStartShift() async {
    Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (context) => const PlantFeedingShiftFrom()));
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final isLoading = ref.watch(isLoadingProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () => goBackHandler.handleGoBack(context),
      child: SafeArea(
        child: Scaffold(
            body: Screen(
          isLoading: isLoading,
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
