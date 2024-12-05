import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditModeProvider extends StateNotifier<bool> {
  EditModeProvider() : super(false);

  void toggleEditMode() {
    state = !state;
  }
}

final editModeProvider = StateNotifierProvider<EditModeProvider, bool>((ref) {
  return EditModeProvider();
});
