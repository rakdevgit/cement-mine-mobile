import 'package:flutter/material.dart';

import 'constant.dart';

void notify(
    {required String? text, Color? color, required BuildContext context}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(
      text ?? "",
      style: const TextStyle(color: Colors.white),
    ),
    backgroundColor: color ?? primaryColor,
    duration: const Duration(seconds: 3),
  ));
}
