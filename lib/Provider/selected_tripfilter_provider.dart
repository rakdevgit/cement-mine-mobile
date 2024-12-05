import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../const/constant.dart';

class TripsFilter extends StateNotifier<TripType> {
  TripsFilter() : super(TripType.all);

  void updateFilter(TripType type) {
    state = type;
  }
 
}

final selectedTripTypeProvider = StateNotifierProvider<TripsFilter, TripType>((ref) {
  return TripsFilter();
});
