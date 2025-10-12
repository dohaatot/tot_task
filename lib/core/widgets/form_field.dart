import 'package:flutter/material.dart';
import 'package:tot_task/core/theme/app_colors.dart';

class DefaultFormField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputAction action;
  final String? Function(String? value) validate;
  final String label;
  final IconData? prefixIcon;
  final TextInputType? type;
  final IconData? suffixIcon;
  final VoidCallback? suffixPressed;
  final Function(String)? onSubmit;
  final bool isPassword;
  final bool isReadOnly;
  final VoidCallback? onTap;
  final void Function(String)? onChanged;
  final Color borderColor;
  final double? height;
  final FocusNode? focusNode;
  final bool isNumeric;

  const DefaultFormField({
    Key? key,
    required this.controller,
    required this.action,
    required this.validate,
    required this.label,
    this.prefixIcon,
    this.type,
    this.suffixIcon,
    this.suffixPressed,
    this.onSubmit,
    this.isPassword = false,
    this.isReadOnly = false,
    this.onTap,
    this.onChanged,
    this.borderColor = AppColors.primary,
    this.height,
    this.focusNode,
    this.isNumeric = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: height,
      child: TextFormField(
        controller: controller,
        keyboardType: isNumeric ? TextInputType.number : type,
        cursorColor: AppColors.primary,
        textInputAction: action,
        onFieldSubmitted: onSubmit,
        onTap: onTap,
        focusNode: focusNode,
        onChanged: onChanged,
        validator: validate,
        obscureText: isPassword,
        readOnly: isReadOnly,
        style: TextStyle(
          color: isDarkMode ? AppColors.textPrimaryDark : AppColors.black,
        ),
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(
            color: isDarkMode ? Colors.white54 : AppColors.textSecondaryLight,
          ),
          prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: borderColor) : null,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: borderColor, width: 2),
          ),
          fillColor: AppColors.primary,
          hoverColor: AppColors.primary,
          suffixIcon: suffixIcon != null
              ? IconButton(
                  icon: Icon(
                    suffixIcon,
                    size: 20,
                    color: isDarkMode ? AppColors.white : AppColors.black,
                  ),
                  onPressed: suffixPressed,
                )
              : null,
        ),
      ),
    );
  }
}
