import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final String? helperText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool isPassword;
  final bool obscureText;
  final bool readOnly;
  final bool compact;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final IconData? prefixIcon;
  final Color? fillColor;
  final ValueChanged<String>? onSubmitted;

  /// اتجاه الكتابة. لو متحددش، الإيميل والتليفون والأرقام وكلمة السر
  /// بيتكتبوا من الشمال لليمين، عشان رموز زي @ و + متتقلبش جوه الواجهة العربي.
  final TextDirection? textDirection;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.helperText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.isPassword = false,
    this.obscureText = false,
    this.readOnly = false,
    this.compact = false,
    this.maxLines = 1,
    this.inputFormatters,
    this.onTap,
    this.prefixIcon,
    this.fillColor,
    this.onSubmitted,
    this.textDirection,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure = widget.isPassword || widget.obscureText;

  static const _ltrKeyboards = [
    TextInputType.emailAddress,
    TextInputType.phone,
    TextInputType.number,
    TextInputType.url,
    TextInputType.visiblePassword,
  ];

  bool get _isLtr =>
      widget.isPassword ||
      widget.obscureText ||
      _ltrKeyboards.contains(widget.keyboardType);

  TextDirection? get _direction =>
      widget.textDirection ?? (_isLtr ? TextDirection.ltr : null);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSizes.sm),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          textDirection: _direction,
          // النص الإنجليزي يفضل لازق في يمين الحقل زي باقي الواجهة.
          textAlign: _direction == TextDirection.ltr
              ? TextAlign.right
              : TextAlign.start,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          obscureText: _obscure,
          maxLines: widget.maxLines,
          readOnly: widget.readOnly,
          showCursor: !widget.readOnly,
          onTap: widget.onTap,
          onFieldSubmitted: widget.onSubmitted,
          decoration: InputDecoration(
            hintText: widget.hint,
            fillColor: widget.fillColor,
            contentPadding: widget.compact
                ? const EdgeInsets.symmetric(
              horizontal: AppSizes.lg,
              vertical: 13,
            )
                : null,
            prefixIcon: widget.prefixIcon == null
                ? null
                : Icon(widget.prefixIcon, size: 22, color: AppColors.primary),
            suffixIcon: widget.isPassword
                ? IconButton(
              icon: Icon(
                _obscure ? LucideIcons.eye : LucideIcons.eyeOff,
                size: 22,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            )
                : null,
          ),
        ),
        if (widget.helperText != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSizes.sm),
            child: Text(
              widget.helperText!,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 14, height: 1.4),
            ),
          ),
      ],
    );
  }
}