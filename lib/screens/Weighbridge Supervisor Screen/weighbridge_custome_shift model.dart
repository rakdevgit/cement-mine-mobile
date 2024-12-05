// import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/screens/drawer_screen/custom_drawer.dart';
import 'package:resize/resize.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../const/resizing.dart';

class WeighbridgeCustomeShiftModel extends ConsumerStatefulWidget {
  const WeighbridgeCustomeShiftModel({super.key});

  @override
  ConsumerState<WeighbridgeCustomeShiftModel> createState() =>
      _WeighbridgeCustomeShiftModelState();
}

class _WeighbridgeCustomeShiftModelState
    extends ConsumerState<WeighbridgeCustomeShiftModel> {
  bool setIsActive = true;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return SafeArea(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Dialog(
            backgroundColor: const Color.fromARGB(255, 18, 19, 21),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.w),
            ),
            child: Container(
              width: 340.0.w(),
              height: 270.0.h(),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.w),
              ),
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 30.0.h()),
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/alert.svg',
                        width: 48.0.w(),
                        height: 48.0.h(),
                      ),
                     const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Are you sure you want to End Shift?',
                        style: TextStyle(
                          color: Color(0xFF303030),
                          fontSize: 16,
                          fontFamily: 'Lato',
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                      SizedBox(
                        height: 55.0.h(),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            width: 120.0.w(),
                            height: 40.0.h(),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.w),
                              color: Color(0xFFFFC000),
                            ),
                            child: InkWell(
                              onTap: Navigator.of(context).pop,
                              child: Text(
                                'No',
                                style: TextStyle(
                                  color: Color(0xFF303030),
                                  fontSize: 14,
                                  fontFamily: 'Lato',
                                  fontWeight: FontWeight.w500,
                                  height: 0,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: null,
                            child: Text(
                              'End Shift',
                              style: TextStyle(
                                color: Color(0xFF303030),
                                fontSize: 14,
                                fontFamily: 'Lato',
                                fontWeight: FontWeight.w500,
                                height: 0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
