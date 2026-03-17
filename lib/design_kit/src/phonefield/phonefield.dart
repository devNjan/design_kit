import 'package:flutter/material.dart';
import 'phonefield_info.dart';

class PhoneField extends StatelessWidget {
  final PhoneFieldInfo phoneFieldInfo;

  const PhoneField({
    super.key,
    required this.phoneFieldInfo,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFocused =
        phoneFieldInfo.focusNode?.hasFocus ?? false;

    return Container(
      width: phoneFieldInfo.width,
      height: phoneFieldInfo.height,
      padding: phoneFieldInfo.padding,
      decoration: BoxDecoration(
        color: phoneFieldInfo.backgroundColor,
        borderRadius: phoneFieldInfo.borderRadius != null
            ? BorderRadius.circular(phoneFieldInfo.borderRadius!)
            : null,
        border: Border.all(
          color: isFocused
              ? (phoneFieldInfo.focusedBorderColor ??
                  phoneFieldInfo.borderColor ??
                  Colors.transparent)
              : (phoneFieldInfo.borderColor ?? Colors.transparent),
          width: phoneFieldInfo.borderWidth ?? 0,
        ),
      ),
      child: Row(
        children: [

          /// FLAG
          if (phoneFieldInfo.flagEmoji != null)
            Text(
              phoneFieldInfo.flagEmoji ?? "",
              style: phoneFieldInfo.flagStyle,
            ),

          /// COUNTRY CODE
          if (phoneFieldInfo.countryCode != null) ...[
            const SizedBox(width: 6),
            Text(
              phoneFieldInfo.countryCode ?? "",
              style: phoneFieldInfo.countryCodeStyle,
            ),
          ],

          const SizedBox(width: 8),

          /// DIVIDER
          if (phoneFieldInfo.dividerWidth != null)
            Container(
              height: 22,
              width: phoneFieldInfo.dividerWidth,
              color: phoneFieldInfo.dividerColor,
            ),

          const SizedBox(width: 12),

          /// TEXT FIELD
          Expanded(
            child: TextFormField(
              controller: phoneFieldInfo.controller,
              focusNode: phoneFieldInfo.focusNode,
              keyboardType: phoneFieldInfo.keyboardType,
              cursorColor: phoneFieldInfo.cursorColor,
              style: phoneFieldInfo.textStyle,
              maxLength: phoneFieldInfo.maxLength,
              decoration: InputDecoration(
                hintText: phoneFieldInfo.hintText,
                hintStyle: phoneFieldInfo.hintStyle,
                counterText: "",
                border: InputBorder.none,
                isCollapsed: true,
              ),
              onChanged: phoneFieldInfo.onChanged,
              validator: phoneFieldInfo.validator,
            ),
          ),
        ],
      ),
    );
  }
}