import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({
    super.key,
    required this.path,
    this.withColorFiler = true,
    this.width,
    this.height
  });
  final String path;
  final bool withColorFiler;
  final double? width;
  final double? height;

  const CustomSvgPicture.withoutColor({super.key, required this.path, this.width, this.height})
    : withColorFiler = false;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return SvgPicture.asset(
      width: width,
      height: height,
      path,
      colorFilter: withColorFiler
          ? ColorFilter.mode(theme.colorScheme.secondary, BlendMode.srcIn)
          : null,
    );
  }
}
