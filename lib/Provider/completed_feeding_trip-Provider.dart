import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/completed_feeding_trip_model.dart';
import 'api_provider.dart';

final getAllCompletedFeedingTripProvider =
    FutureProvider.family<GetCompletedFeedingTripByDate?, String?>(
        (ref, token) async {
  var api = ref.read(apiProvider);
  return api.getCompletedFeedingTrip(token: token);
});
