import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'constant.dart';
import 'notify.dart';

class GoBackHandler extends StateNotifier<bool> {
  GoBackHandler() : super(false);

  void setShouldNavigateBack(bool value) {
    state = value;
  }

  Future<bool> handleGoBack(BuildContext context) async {
    if (state) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text('Navigating back...'),
      //     duration: Duration(seconds: 1),
      //   ),
      // );
      await Future.delayed(Duration(seconds: 1));
      Navigator.pop(context);
      return Future.value(true);
    } else {
      notify(
        context: context,
        text: 'Press Back Again To Exit The App',
        color: primaryColor,
      );
      SystemNavigator.pop();

      return Future.value(true);
    }
  }
}
