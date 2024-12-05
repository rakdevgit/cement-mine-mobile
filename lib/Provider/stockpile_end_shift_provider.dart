import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/stockpile_end_shift_model.dart';
import 'api_provider.dart';

final getStockpileEndShiftProvider =
    FutureProvider<StockpileEndShiftModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getStockpileEndShiftData();
});
