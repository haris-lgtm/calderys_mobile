import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final String? hintText;
  final bool? obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final int? maxline;
  final bool? readOnly;
  final String? initValue;
  final FormFieldValidator<String>? validator;
  final void Function()? onTap;

  const AppTextField({
    super.key,
    this.hintText,
    this.obscureText,
    this.suffixIcon,
    this.keyboardType,
    this.controller,
    this.maxline,
    this.onTap,
    this.readOnly,
    this.initValue,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly ?? false,
      maxLines: maxline ?? 1,
      controller: controller,
      initialValue: controller == null ? initValue : null,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      validator: validator,
      decoration: InputDecoration(
        suffixIcon: suffixIcon ?? const Offstage(),
        labelStyle: const TextStyle(fontSize: 14),
        hintText: hintText ?? "",
        focusColor: AppColors.white,
        border: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.secondaryColor)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(10.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.secondaryColor),
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      onTap: onTap,
    );
  }
}

class AppTextField3 extends StatelessWidget {
  final String? hintText;
  final bool? obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;

  const AppTextField3({super.key, this.hintText, this.obscureText, this.suffixIcon, this.keyboardType, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      maxLines: 6,
      validator: validator,
      decoration: InputDecoration(
        labelStyle: const TextStyle(fontSize: 14),
        hintText: hintText ?? "",
        focusColor: AppColors.white,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.secondaryColor),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).primaryColor)),
        disabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.secondaryColor)),
        enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.secondaryColor)),
        errorBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.secondaryColor)),
      ),
    );
  }
}
