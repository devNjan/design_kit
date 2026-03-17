import 'package:flutter/material.dart';
import 'text_field_widget_info.dart';

class TextFieldWidget extends StatelessWidget {
  final TextFieldWidgetInfo? textFieldWidgetInfo;

  const TextFieldWidget({super.key, this.textFieldWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: textFieldWidgetInfo?.width,
      height: textFieldWidgetInfo?.height,
      child: TextField(
        controller: textFieldWidgetInfo?.controller,
        keyboardType: textFieldWidgetInfo?.keyboardType,
        readOnly: textFieldWidgetInfo?.readOnly ?? false,
        textCapitalization:
            textFieldWidgetInfo?.textCapitalization ?? TextCapitalization.none,
        onTap: textFieldWidgetInfo?.onTap,
        decoration: InputDecoration(
          hintText: textFieldWidgetInfo?.hintText,

          prefixIcon: textFieldWidgetInfo?.prefixIcon != null
              ? Icon(textFieldWidgetInfo?.prefixIcon)
              : null,

          suffixIcon: textFieldWidgetInfo?.suffixIcon != null
              ? Icon(textFieldWidgetInfo?.suffixIcon)
              : null,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.grey),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }
}