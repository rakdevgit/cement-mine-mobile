import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/get_all_dumpers_List_model.dart';

import 'api_provider.dart';

final getAllStockpileDumpersListProvider =
    FutureProvider<GetAllDumpersListModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getAllStockpileData();
});
