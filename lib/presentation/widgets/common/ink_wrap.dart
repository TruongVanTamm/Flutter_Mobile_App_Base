import 'package:flutter/material.dart';

class InkWrap extends StatelessWidget {
  final Color? bgColor;
  final Gradient? bgGradient;
  final bool disableSplash;
  final bool disableHighlight;
  final Color? splashColor;
  final Color? highlightColor;
  final DecorationImage? decorationImage;
  final BorderRadiusGeometry? borderRadius;
  final VoidCallback? onTap;
  final Widget child;

  const InkWrap({
    super.key,
    this.bgColor,
    this.bgGradient,
    this.disableSplash = false,
    this.disableHighlight = false,
    this.splashColor,
    this.highlightColor,
    this.borderRadius,
    this.decorationImage,
    this.onTap,
    required this.child,
  });

  ShapeBorder? getCustomBorder() {
    if (borderRadius != null) {
      return RoundedRectangleBorder(borderRadius: borderRadius!);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () {},
        splashColor: disableSplash ? Colors.transparent : splashColor,
        highlightColor: disableHighlight ? Colors.transparent : highlightColor,
        customBorder: getCustomBorder(),
        child: Ink(
          decoration: BoxDecoration(
            color: bgColor,
            gradient: bgGradient,
            borderRadius: borderRadius,
            image: decorationImage,
          ),
          child: child,
        ),
      ),
    );
  }
}
