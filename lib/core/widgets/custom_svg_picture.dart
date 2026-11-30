import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({
    super.key,
    required this.path,
    this.withColorFiler = true,
  });
  final String path;
  final bool withColorFiler;

  const CustomSvgPicture.withoutColor({super.key, required this.path})
    : withColorFiler = false;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return SvgPicture.asset(
      path,
      colorFilter: withColorFiler
          ? ColorFilter.mode(theme.colorScheme.secondary, BlendMode.srcIn)
          : null,
    );
  }
}
