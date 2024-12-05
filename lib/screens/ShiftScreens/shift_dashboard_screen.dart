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
import '../../widgets/dashboard_top.dart';
import '../../widgets/page.dart';
import 'shift_from.dart';
import '../../const/resizing.dart';

class ShiftDashboard extends ConsumerStatefulWidget {
  final bool? isLogedIn;
  const ShiftDashboard({super.key, this.isLogedIn});

  @override
  ConsumerState<ShiftDashboard> createState() => _ShiftDashboardState();
}

class _ShiftDashboardState extends ConsumerState<ShiftDashboard> {
  // bool _isLogedIn = false;
  DateFormat dateFormat = DateFormat("MMMM d, yyyy h:mm a");
  // bool _hasRun = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(isLoadingProvider.notifier).state = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final isLoading = ref.watch(isLoadingProvider);
    final goBackHandler = ref.watch(goBackHandlerProvider.notifier);

    submitStartShift() async {
      ref.read(isLoadingProvider.notifier).state = true;

      var api = ApiService();
      var response = await api.getstartShift(
        shiftStartTime: dateFormat.format(DateTime.now()).toString(),
      );
      ref.read(isLoadingProvider.notifier).state = false;

      if (response == null) {
        notify(
            text: 'Unable To Start Shift',
            color: const Color.fromARGB(255, 124, 8, 0),
            context: context);
      } else {
        print("response=============================== $response");
        String formattedDate = dateFormat.format(DateTime.now()).toString();
        notify(
            text: 'Shift has started successfully on $formattedDate',
            color: Colors.green,
            context: context);

        // await AppSharedPrefrence.appSharedPrefrence.setLatLong('true');
        await AppSharedPrefrence.appSharedPrefrence
            .setMaterialExtractionShiftId(response.data?.id);
        AppSharedPrefrence.appSharedPrefrence
            .settMaterialExtractionRole('Material Extraction Supervisor');
        print('Material Extraction Shift ID set to: ${response.data?.id}');

        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const ShiftFrom()));
      }
    }
 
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
