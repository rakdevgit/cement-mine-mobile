import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/initial_form_model.dart';
import 'api_provider.dart';

final initialFormProvider = FutureProvider<InitialFormModel?>((ref) async {
  var api = ref.read(apiProvider);
  return api.getInitialFormData();
});
