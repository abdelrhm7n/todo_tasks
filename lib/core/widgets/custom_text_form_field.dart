import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines,
    this.validator,
    required this.title,
  });
  final TextEditingController controller;
  final String hintText;
  final String title;
  final int? maxLines;
  final Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 25),
        Text(
          title,
          style: theme.textTheme.displaySmall!.copyWith(fontSize: 16),
        ),
        SizedBox(height: 10),
        TextFormField(
          validator: validator != null
              ? (String? value) => validator!(value)
              : null,
          controller: controller,
          cursorColor: Colors.white,
          style: theme.textTheme.labelMedium,
          decoration: InputDecoration(hintText: hintText),
          maxLines: maxLines,
        ),
      ],
    );
  }
}
