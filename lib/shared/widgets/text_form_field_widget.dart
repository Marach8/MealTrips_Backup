import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTextFieldWidget extends StatelessWidget {
  final String? hintText;
  final TextEditingController controller;
  final Widget? prefixIcon, suffixIcon;
  final Color? fillColor, hintColor;
  final bool? filled, hideBorder, obscureText, isDense;
  final int? maxLines, maxLength;
  final EdgeInsetsGeometry? contentPadding;
  final String? Function(String?)? validator;
  final TextInputType? keyBoardType;
  final Iterable<String>? autofillHints;
  final void Function(String?)? onSaved, onChanged;

  
  const MealTripsTextFieldWidget({
    super.key,
    this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor,
    this.filled,
    this.hideBorder,
    this.hintColor,
    this.isDense,
    this.obscureText,
    this.validator,
    this.maxLines,
    this.maxLength,
    this.onChanged,
    this.onSaved,
    this.contentPadding,
    this.keyBoardType,
    this.autofillHints
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(        
      cursorColor: hintColor ?? MealTripsColors.brandBlack,
      controller: controller,
      obscureText: obscureText ?? false,
      validator: validator,
      maxLines: maxLines ?? 1,
      maxLength: maxLength,
      keyboardType: keyBoardType,
      onSaved: onSaved,
      onChanged: onChanged,
      autofillHints: autofillHints,
      obscuringCharacter: MealTripsOtherStrings.STAR,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: MealTripsColors.brandBlack,
      ),
      decoration: InputDecoration(
        isDense: isDense ?? true,
        suffixIconConstraints: const BoxConstraints(
          maxWidth: 30,
        ),
        contentPadding: contentPadding ?? const EdgeInsets.fromLTRB(10, 13, 10, 13),
        fillColor: fillColor ?? MealTripsColors.almostWhite,
        filled: filled ?? true,
        prefixIconConstraints: BoxConstraints(
          maxWidth: 150.w,
          maxHeight: 50
        ),
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: MealTripsColors.veryLightWhite
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        enabledBorder: hideBorder ?? false ? null : const OutlineInputBorder().copyWith(
          borderRadius: BorderRadius.circular(6).r,
          borderSide: BorderSide(
            color: MealTripsColors.grey,
            width: 1
          )
        ),
        errorMaxLines: 3,
        errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: MealTripsColors.brandrange
        ),
        errorBorder: const OutlineInputBorder().copyWith(
          borderRadius: BorderRadius.circular(6).r,
          borderSide: BorderSide(
            color: MealTripsColors.redColor,
            width: 0.2
          )
        ),
        focusedErrorBorder: const OutlineInputBorder().copyWith(
          borderRadius: BorderRadius.circular(6).r,
          borderSide: BorderSide(
            color: MealTripsColors.redColor,
            width: 0.2
          )
        ),
        focusedBorder: const OutlineInputBorder().copyWith(
          borderRadius: BorderRadius.circular(6).r,
          borderSide: BorderSide(
            color: MealTripsColors.lightBlack,
            width: 0.2
          ),
        ),
      ),
    );
  }
}