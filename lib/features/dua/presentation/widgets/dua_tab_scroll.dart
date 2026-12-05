import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Shared scroll padding for Dua tab bodies (Dua is outside the tab shell).
EdgeInsets duaTabScrollPadding(BuildContext context) {
  final safeBottom = MediaQuery.paddingOf(context).bottom;
  return EdgeInsets.fromLTRB(
    20.w,
    12.h,
    20.w,
    (safeBottom > 0 ? safeBottom : 12.h) + 16.h,
  );
}

/// Single [CustomScrollView] wrapper used by all Dua tabs for smooth scrolling.
class DuaTabScrollView extends StatelessWidget {
  const DuaTabScrollView({super.key, required this.slivers});

  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: duaTabScrollPadding(context),
          sliver: SliverMainAxisGroup(slivers: slivers),
        ),
      ],
    );
  }
}
