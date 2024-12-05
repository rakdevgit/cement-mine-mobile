import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Provider/initial_form_provider.dart';
import '../Provider/selected_tripfilter_provider.dart';
import '../const/constant.dart';

class TripsFilterWidget extends ConsumerWidget {
  const TripsFilterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? material = 'Mineral';
    final filterapplies = ref.watch(selectedTripTypeProvider);
    final formdata = ref.watch(initialFormProvider);

    formdata.when(
      data: (completeData) {
        material = completeData?.data?.material?.first ?? 'Mineral';
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            ref
                .read(selectedTripTypeProvider.notifier)
                .updateFilter(TripType.all);
          },
          child: Container(
            width: 100,
            height: 30,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: filterapplies == TripType.all
                  ? const Color(0xFFFFC000)
                  : const Color(0xFFF6F6F6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              'All Trips',
              style: TextStyle(
                color: Color(0xFF303030),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        GestureDetector(
          onTap: () {
            ref
                .read(selectedTripTypeProvider.notifier)
                .updateFilter(TripType.minerals);
          },
          child: Container(
            width: 100,
            height: 30,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: filterapplies == TripType.minerals
                  ? const Color(0xFFFFC000)
                  : const Color(0xFFF6F6F6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child:  Text(
              material??'Mineral',
              style: TextStyle(
                color: Color(0xFF303030),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        GestureDetector(
          onTap: () {
            ref
                .read(selectedTripTypeProvider.notifier)
                .updateFilter(TripType.waste);
          },
          child: Container(
            width: 100,
            height: 30,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: filterapplies == TripType.waste
                  ? const Color(0xFFFFC000)
                  : const Color(0xFFF6F6F6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              'Waste',
              style: TextStyle(
                color: Color(0xFF303030),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
        )
      ],
    );
  }
}
