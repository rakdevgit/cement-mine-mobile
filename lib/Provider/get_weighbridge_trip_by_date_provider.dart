import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/get_trip_by_date_model.dart';
import 'api_provider.dart';

final getAllWeighbridgeTripByDateProvider =
    FutureProvider<GetTripsByDateModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getWeighbridgeTripByDate();
});
