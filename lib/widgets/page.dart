import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

class Screen extends StatelessWidget {
  const Screen(
      {super.key,
      required this.children,
      this.scrollController,
      this.appBar,
      this.floatingActionButton,
      this.image,
      this.padding,
      this.safeArea});
  final List<Widget> children;
  final AppBar? appBar;
  final ScrollController? scrollController;
  final Widget? floatingActionButton;
  final DecorationImage? image;
  final EdgeInsetsGeometry? padding;
  final bool? safeArea;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: safeArea ?? true,
      child: Scaffold(
        appBar: appBar,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: floatingActionButton,
        body: Container(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          decoration: BoxDecoration(
            image: image,
          ),
          child: ListView(
            physics: scrollController != null
                ? const NeverScrollableScrollPhysics()
                : null,
            controller: scrollController,
            padding: padding,
            children: children,
          ),
        ),
      ),
    );
  }
}
