import 'package:flutter_riverpod/flutter_riverpod.dart';

class RoleNavigation extends StateNotifier {
  RoleNavigation() : super(0);

  void changeRole(int role) {
    state = role;
  }
}
