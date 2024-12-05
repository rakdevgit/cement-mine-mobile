import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/get_shift_data_Model.dart';
import 'api_provider.dart';

final getEndShiftDataProvider =
    FutureProvider.family<GetShiftDataModel?, String>((ref, shiftId) async {
  var api = ref.read(apiProvider);
  return api.getEndShifData(shiftId: shiftId);
});
