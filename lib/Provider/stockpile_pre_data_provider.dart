import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/stockpile_shift_pre_data_Model.dart';
import 'api_provider.dart';

final getStockpileShiftPredataProvider =
    FutureProvider<GetStockpileShiftPreDataModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getStockpileShiftPredata();
});
