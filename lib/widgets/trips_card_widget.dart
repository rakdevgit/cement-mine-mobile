import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/models/task_model.dart';
import 'package:resize/resize.dart';

import '../Provider/initial_form_provider.dart';
import '../const/constant.dart';
import '../models/get_trip_by_date_model.dart';

class TripsCardWidget extends ConsumerWidget {
  TripsCardWidget({
    super.key,
    required this.trip,
    this.showDestinationName = true,
  });

  List<GetTripByDateModelData>? trip;
  final bool showDestinationName;

  @override
  Widget build(BuildContext context, ref) {
    final formdata = ref.watch(initialFormProvider);
    String? material = 'Mineral';

    formdata.when(
      data: (completeData) {
        material = completeData?.data?.material?.first ?? 'Mineral';
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    // return Container(
    //   height: 150,
    //   padding: const EdgeInsets.all(10),
    //   decoration: ShapeDecoration(
    //     shape: RoundedRectangleBorder(
    //       side: const BorderSide(width: 1, color: Color(0xFFEBEBEB)),
    //       borderRadius: BorderRadius.circular(10),
    //     ),
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Row(
    //             children: [
    //               trip.material == material
    //                   ? SvgPicture.asset('assets/icons/stone.svg',
    //                       width: 20.w, height: 20.h)
    //                   : SvgPicture.asset('assets/icons/waste.svg',
    //                       width: 17.w, height: 17.h),
    //               const SizedBox(
    //                 width: 10,
    //               ),
    //               Text(
    //                 trip.dumper?.dumperNumber ?? '',
    //                 style: const TextStyle(
    //                   color: Color(0xFF1E1E1E),
    //                   fontSize: 16,
    //                   fontWeight: FontWeight.w500,
    //                   height: 0,
    //                 ),
    //               ),
    //             ],
    //           ),
    //           Container(
    //             width: 77,
    //             height: 25,
    //             alignment: Alignment.center,
    //             decoration: ShapeDecoration(
    //               color: const Color(0xFFF49025),
    //               shape: RoundedRectangleBorder(
    //                 borderRadius: BorderRadius.circular(30),
    //               ),
    //             ),
    //             child: const Text(
    //               'InProgress',
    //               style: TextStyle(
    //                 color: Color(0xFF1E1E1E),
    //                 fontSize: 12,
    //                 fontWeight: FontWeight.w600,
    //                 height: 0,
    //               ),
    //             ),
    //           )
    //         ],
    //       ),
    //       const SizedBox(
    //         height: 10,
    //       ),
    //       const Divider(
    //         color: Color(0xFFEBEBEB),
    //         height: 0.5,
    //       ),
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         children: [
    //           SizedBox(
    //             width: 150,
    //             height: 25,
    //             child: ListTile(
    //               leading: Icon(Icons.navigation_outlined,
    //                   color: darkGrey, size: 16),
    //               horizontalTitleGap: 2,
    //               contentPadding: EdgeInsets.zero,
    //               title: Text(
    //                 trip.pit?.pitName ?? '',
    //                 style: const TextStyle(
    //                   color: Color(0xFF757575),
    //                   fontSize: 14,
    //                   fontWeight: FontWeight.w400,
    //                   height: 0,
    //                 ),
    //               ),
    //             ),
    //           ),
    //           SizedBox(
    //             width: 150,
    //             height: 25,
    //             child: ListTile(
    //               leading: showDestinationName
    //                   ? Icon(Icons.location_on_outlined,
    //                       color: darkGrey, size: 16)
    //                   : SizedBox.shrink(),

    //               // Icon(Icons.location_on_outlined,
    //               //     color: darkGrey, size: 16),

    //               horizontalTitleGap: 2,
    //               contentPadding: EdgeInsets.zero,
    //               title: showDestinationName // Use the parameter here
    //                   ? Text(
    //                       trip.destination?.destinationName ?? '',
    //                       style: const TextStyle(
    //                         color: Color(0xFF757575),
    //                         fontSize: 14,
    //                         fontWeight: FontWeight.w400,
    //                         height: 0,
    //                       ),
    //                     )
    //                   : SizedBox
    //                       .shrink(), // Display nothing if condition is false
    //             ),
    //           ),
    //         ],
    //       ),
    //       SizedBox(
    //         width: 300,
    //         height: 25,
    //         child: ListTile(
    //           leading:
    //               Icon(Icons.person_outline_rounded, color: darkGrey, size: 16),
    //           horizontalTitleGap: 2,
    //           contentPadding: EdgeInsets.zero,
    //           title: Text(
    //             trip.dumperOperator?.operatorName ?? '',
    //             style: const TextStyle(
    //               color: Color(0xFF757575),
    //               fontSize: 14,
    //               fontWeight: FontWeight.w400,
    //               height: 0,
    //             ),
    //           ),
    //         ),
    //       ),

    //       SizedBox(
    //         width: 300,
    //         height: 25,
    //         child: ListTile(
    //           leading:
    //               Icon(Icons.access_time_outlined, color: darkGrey, size: 16),
    //           horizontalTitleGap: 2,
    //           contentPadding: EdgeInsets.zero,
    //           title: Text(
    //             trip.loadingEndTime ?? '',
    //             style: const TextStyle(
    //               color: Color(0xFF757575),
    //               fontSize: 14,
    //               fontWeight: FontWeight.w400,
    //               height: 0,
    //             ),
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        child: Column(
          children: [
            Container(
              height: 150.h,
              padding: const EdgeInsets.all(10),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(width: 1, color: Color(0xFFEBEBEB)),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          trip?.first.material == material
                              ? SvgPicture.asset('assets/icons/stone.svg',
                                  width: 20.w, height: 20.h)
                              : SvgPicture.asset('assets/icons/waste.svg',
                                  width: 17.w, height: 17.h),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            trip?.first.dumper?.dumperNumber ?? '',
                            style: const TextStyle(
                              color: Color(0xFF1E1E1E),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 0,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 77,
                        height: 25,
                        alignment: Alignment.center,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFF49025),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'InProgress',
                          style: TextStyle(
                            color: Color(0xFF1E1E1E),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            height: 0,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Divider(
                    color: Color(0xFFEBEBEB),
                    height: 0.5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 150,
                        height: 25,
                        child: ListTile(
                          leading: Icon(Icons.navigation_outlined,
                              color: darkGrey, size: 16),
                          horizontalTitleGap: 2,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            trip?.first.pit?.pitName ?? '',
                            style: const TextStyle(
                              color: Color(0xFF757575),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 0,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        height: 35,
                        child: ListTile(
                          leading: showDestinationName
                              ? Icon(Icons.location_on_outlined,
                                  color: darkGrey, size: 16)
                              : const SizedBox.shrink(),
                          horizontalTitleGap: 2,
                          contentPadding: EdgeInsets.zero,
                          title: showDestinationName
                              ? Text(
                                  trip?.first.destination?.destinationName ??
                                      '',
                                  style: const TextStyle(
                                    color: Color(0xFF757575),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    height: 0,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 300,
                    height: 25,
                    child: ListTile(
                      leading: Icon(Icons.person_outline_rounded,
                          color: darkGrey, size: 16),
                      horizontalTitleGap: 2,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        trip?.first.dumperOperator?.operatorName.toString() ??
                            '',
                        style: const TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 300,
                    height: 25,
                    child: ListTile(
                      leading: Icon(Icons.access_time_outlined,
                          color: darkGrey, size: 16),
                      horizontalTitleGap: 2,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        trip?.first.loadingEndTime ?? '',
                        style: const TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Add more widgets here if needed
          ],
        ),
      ),
    );
  }
}
