import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weighbridge_dashboard_model.dart';
import 'api_provider.dart';

final getWeighbridgeDashboardProvider =
    FutureProvider<WeighbridgeDashboardModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getWeighbridgeDashboardData();
});
