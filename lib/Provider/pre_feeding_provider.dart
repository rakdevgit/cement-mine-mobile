import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pre_feeding_data_model.dart';
import 'api_provider.dart';

final getPreFeedingDataProvider =
    FutureProvider.family<GetPreFeedingModel?, String?>((ref, token) async {
  var api = ref.read(apiProvider);
  return api.getPreFeedingData(token: token);
});
