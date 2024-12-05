import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/get_tripData_by_dumper_id_model.dart';
import 'api_provider.dart';

final getTripDataByDumperIdProvider =
    FutureProvider.family<GetTripDataByDumperId?, String>(
        (ref, dumperId) async {
  var api = ref.read(apiProvider);
  return api.getTripByDumperId(dumperId: dumperId);
});
