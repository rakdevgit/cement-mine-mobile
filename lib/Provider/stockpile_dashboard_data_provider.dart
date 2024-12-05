import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/stockpile_dashboard_model.dart';

import 'api_provider.dart';

final getStockpileDashboardProvider =
    FutureProvider<StockpileDashboardModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getStockpileDashboardData();
});
