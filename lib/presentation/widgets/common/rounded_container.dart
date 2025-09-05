import 'package:flutter/material.dart';

class RoundedContainer extends StatelessWidget {
  final Widget? child;
  final Color? color;
  final double borderRadius;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final DecorationImage? image;
  final bool isCircle;
  final BoxBorder? boxBorder;
  final List<BoxShadow>? boxShadow;
  final BoxConstraints? constraints;

  const RoundedContainer({
    super.key,
    this.child,
    this.color,
    this.borderRadius = 20,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.alignment,
    this.image,
    this.isCircle = false,
    this.boxBorder,
    this.boxShadow,
    this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: constraints,
      decoration: BoxDecoration(
        color: color,
        image: image,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle ? null : BorderRadius.circular(borderRadius),
        border: boxBorder,
        boxShadow: boxShadow,
      ),
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      alignment: alignment,
      child: child,
    );
  }
}
