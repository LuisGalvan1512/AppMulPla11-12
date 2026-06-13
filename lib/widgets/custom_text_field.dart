import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final Widget? prefix;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.placeholder,
    this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.onChanged,
    this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      onChanged: onChanged,
      padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
      prefix: prefix ?? (prefixIcon != null
          ? Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Icon(
                prefixIcon,
                color: AppTheme.textSecondaryColor,
                size: 20,
              ),
            )
          : null),
      placeholderStyle: const TextStyle(
        color: CupertinoColors.placeholderText,
        fontSize: 15,
      ),
      style: const TextStyle(
        color: AppTheme.textPrimaryColor,
        fontSize: 15,
      ),
      decoration: BoxDecoration(
        color: const Color(0x80E5E5EA), // Very soft gray background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: CupertinoColors.transparent,
          width: 1.0,
        ),
      ),
    );
  }
}
