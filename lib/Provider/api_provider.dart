import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/api/api.dart';

final apiProvider = Provider<ApiService>((ref) => ApiService());

