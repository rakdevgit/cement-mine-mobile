import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/get_all_track_list_data_model.dart';
import 'api_provider.dart';

final getAllTrackListProvider =
    FutureProvider.family<GetAllTrackData?, String?>((ref, token) async {
  var api = ref.read(apiProvider);
  return api.getAllTrackListData(token: token);
});
