import 'package:flutter/material.dart';

void mySnackBar({required String text, required BuildContext context}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  OverlayEntry overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      bottom: 10,
      left: 10,
      right: 10,
      child: Material(
        elevation: 10.0,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 124, 8, 0),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ),
  );

  // Insert the overlay entry into the overlay
  Overlay.of(context).insert(overlayEntry);

  // Automatically remove the overlay entry after 3 seconds
  Future.delayed(const Duration(seconds: 2), () {
    overlayEntry.remove();
  });
}
