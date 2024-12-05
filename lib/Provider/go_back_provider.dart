import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../const/go_back.dart';

final goBackHandlerProvider = StateNotifierProvider<GoBackHandler, bool>((ref) {
  return GoBackHandler();
});
