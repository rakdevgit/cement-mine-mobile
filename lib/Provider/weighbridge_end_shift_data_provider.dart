import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weighbridge_end_shift_model.dart';
import 'api_provider.dart';

final getWeighbridgeEndShiftProvider =
    FutureProvider<WeighbridgeEndShiftModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getWeighbridgeEndShiftData();
});
