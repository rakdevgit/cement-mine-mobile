import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/models/get_user_profile_model.dart';

import 'api_provider.dart';

final getUserProfileProvider =
    FutureProvider.family<GetUserProfile?, String?>((ref, userId) async {
  var api = ref.read(apiProvider);
  return api.getUserProfile(userId: userId ?? '');
});
