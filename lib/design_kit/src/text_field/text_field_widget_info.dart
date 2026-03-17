import 'package:flutter/material.dart';

class TextFieldWidgetInfo {
  final String? hintText;
  final double? width;
  final double? height;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onTap;
  final TextCapitalization? textCapitalization;

  const TextFieldWidgetInfo({
    this.hintText,
    this.width,
    this.height,
    this.controller,
    this.keyboardType,
    this.readOnly,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.textCapitalization,
  });
}