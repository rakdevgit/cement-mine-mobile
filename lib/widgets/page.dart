import 'package:flutter/material.dart';
import 'package:resize/resize.dart';

class Screen extends StatelessWidget {
  const Screen({
    Key? key,
    required this.children,
    this.appBar,
    this.scrollController,
    this.floatingActionButton,
    this.image,
    this.padding,
    this.safeArea,
    this.physics,
    this.isLoading = false,
  }) : super(key: key);
  final List<Widget> children;
  final AppBar? appBar;
  final ScrollController? scrollController;
  final Widget? floatingActionButton;
  final DecorationImage? image;
  final EdgeInsetsGeometry? padding;
  final bool? safeArea;
  final ScrollPhysics? physics;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: floatingActionButton,
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            decoration: BoxDecoration(
              image: image,
            ),
            child: ListView(
              physics: physics,
              controller: scrollController,
              padding: padding,
              children: children,
            ),
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
