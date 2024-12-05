import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/stockpile_trip_model.dart';
import 'api_provider.dart';

final getAllStockpileTripDataProvider =
    FutureProvider<StockpileTripModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getStockpileTrips();
});
