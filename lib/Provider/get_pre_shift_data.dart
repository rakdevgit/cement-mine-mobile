import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/shift_predata_model.dart';
import 'api_provider.dart';

final getAllPreShiftDataProvider =
    FutureProvider<ShiftPredataModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getShiftPredata();
});
