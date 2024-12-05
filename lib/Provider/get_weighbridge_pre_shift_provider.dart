import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weighbridge_shift_pre_data_model.dart';
import 'api_provider.dart';

final getWeighbridgeShiftPredataProvider =
    FutureProvider<GetWeighbridgeShiftPreDataModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getWeighbridgeShiftPredata();
});
