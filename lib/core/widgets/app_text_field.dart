import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_metrics.dart';
import '../theme/app_text_styles.dart';

/// Rounded input used on the login, register and event edit screens:
/// 48 tall, 14 radius, surface fill, 1px border, muted icons.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.maxLines = 1,
    this.minLines,
    this.height,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final int maxLines;
  final int? minLines;

  /// Fixed height for multi-line inputs (the description field is 179 tall on
  /// the event edit frame). When set the field fills it and scrolls inside.
  final double? height;

  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final radius = BorderRadius.circular(AppMetrics.fieldRadius);
    final borderSide = BorderSide(
      color: palette.border,
      width: AppMetrics.fieldBorderWidth,
    );
    final expands = widget.height != null;

    final field = TextFormField(
      controller: widget.controller,
      obscureText: _hidden,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      expands: expands,
      maxLines: expands ? null : (widget.obscure ? 1 : widget.maxLines),
      minLines: expands ? null : widget.minLines,
      textAlignVertical: expands ? TextAlignVertical.top : TextAlignVertical.center,
      textCapitalization: widget.textCapitalization,
      autofillHints: widget.autofillHints,
      onChanged: widget.onChanged,
      cursorColor: palette.accent,
      style: AppTextStyles.fieldStyle(context),
      decoration: InputDecoration(
        isDense: !expands,
        filled: true,
        fillColor: palette.surface,
        hintText: widget.hint,
        hintStyle: AppTextStyles.hintStyle(context),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: expands ? 16 : 14,
        ),
        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(widget.prefixIcon, size: 20, color: palette.textMuted),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIcon: widget.obscure
            ? IconButton(
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: Icon(
                  _hidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                  color: palette.textMuted,
                ),
                tooltip: _hidden ? 'Show password' : 'Hide password',
              )
            : null,
        border: OutlineInputBorder(borderRadius: radius, borderSide: borderSide),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: borderSide,
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: borderSide,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: palette.accent, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: palette.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: palette.danger, width: 1.4),
        ),
        errorStyle: TextStyle(
          fontFamily: AppTextStyles.fontFamily,
          fontSize: 11,
          height: 1.3,
          color: palette.danger,
        ),
      ),
    );

    if (widget.height == null) return field;
    return SizedBox(height: widget.height, child: field);
  }
}
