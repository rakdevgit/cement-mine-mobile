import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/MaterialSupervisordDashboardModel.dart';
import 'api_provider.dart';

final getAllMaterialSupervisordDashboardProvider =
    FutureProvider<MaterialSupervisordDashboard?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getAllMaterialSupervisordDashboard();
});
