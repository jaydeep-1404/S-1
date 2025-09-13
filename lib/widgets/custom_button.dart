import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import '../core/app_export.dart';
import 'custom_image_view.dart';

class CustomButtonExtended extends StatelessWidget {
  const CustomButtonExtended({
    Key? key,
    this.text,
    this.onPressed,
    this.variant,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.isUppercase,
    this.borderRadius,
    this.padding,
    this.prefixWidget,
    this.suffixWidget,
    this.childWidget, // 👈 add
    this.isLoading = false,
    this.isDisabled = false,
  }) : super(key: key);

  final String? text;
  final VoidCallback? onPressed;
  final CustomButtonVariant? variant;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool? isUppercase;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final Widget? childWidget; // 👈 add
  final bool isLoading;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final buttonVariant = variant ?? CustomButtonVariant.gradient;
    final buttonText = (isUppercase ?? _getDefaultUppercase(buttonVariant))
        ? text?.toUpperCase()
        : text;

    switch (buttonVariant) {
      case CustomButtonVariant.gradient:
        return _buildGradientButton(buttonText ?? "");
      case CustomButtonVariant.textOnly:
        return _buildTextButton(buttonText ?? "");
    }
  }

  Widget _buildGradientButton(String buttonText) {
    return Container(
      width: width ?? 146.h,
      height: height ?? 32.h,
      decoration: BoxDecoration(
        gradient: backgroundColor != null
            ? null
            : LinearGradient(
          colors: [appTheme.colorFF7600FD, appTheme.colorFF3B0E79],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        color: backgroundColor,
        borderRadius: borderRadius ?? _getDefaultBorderRadius(),
      ),
      child: ElevatedButton(
        onPressed: (isLoading || isDisabled) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.transparentCustom,
          shadowColor: appTheme.transparentCustom,
          padding:
          padding ?? EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? _getDefaultBorderRadius(),
          ),
          elevation: isDisabled ? 0 : null,
        ),
        child: isLoading
            ? SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            color: appTheme.white,
            strokeWidth: 2.5,
          ),
        )
            : childWidget ?? // 👈 allow custom widget
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (prefixWidget != null) ...[
                  prefixWidget!,
                  SizedBox(width: 8.h),
                ],
                Text(
                  buttonText,
                  style: TextStyleHelper.instance.bodyTextRoboto.copyWith(
                    color: textColor ?? appTheme.whiteCustom,
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                  ),
                ),
                if (suffixWidget != null) ...[
                  SizedBox(width: 8.h),
                  suffixWidget!,
                ],
              ],
            ),
      ),
    );
  }

  Widget _buildTextButton(String buttonText) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: (isLoading || isDisabled) ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: padding ?? EdgeInsets.zero,
        ),
        child: isLoading
            ? SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2.5),
        )
            : childWidget ?? // 👈 allow custom widget
            Text(
              buttonText,
              style: TextStyleHelper.instance.bodyTextRoboto.copyWith(
                color: textColor ?? appTheme.colorFF3B0E79,
                fontSize: fontSize,
                fontWeight: fontWeight,
              ),
            ),
      ),
    );
  }

  BorderRadius _getDefaultBorderRadius() {
    return BorderRadius.only(
      topRight: Radius.circular(16.h),
      bottomRight: Radius.circular(16.h),
    );
  }

  bool _getDefaultUppercase(CustomButtonVariant variant) {
    return variant == CustomButtonVariant.textOnly;
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.variant,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.isUppercase,
    this.borderRadius,
    this.padding,
    this.childWidget,
    this.isLoading = false,
    this.loaderColor,
    this.loaderSize,
  }) : super(key: key);

  final String text;
  final VoidCallback? onPressed;
  final CustomButtonVariant? variant;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool? isUppercase;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Widget? childWidget;
  final bool isLoading;
  final Color? loaderColor;
  final double? loaderSize;

  @override
  Widget build(BuildContext context) {
    final buttonVariant = variant ?? CustomButtonVariant.gradient;
    final buttonText = (isUppercase ?? _getDefaultUppercase(buttonVariant))
        ? text.toUpperCase()
        : text;

    switch (buttonVariant) {
      case CustomButtonVariant.gradient:
        return _buildGradientButton(buttonText);
      case CustomButtonVariant.textOnly:
        return _buildTextButton(buttonText);
    }
  }

  Widget _buildGradientButton(String buttonText) {
    return Container(
      width: width ?? 146.h,
      height: height ?? 32.h,
      decoration: BoxDecoration(
        gradient: backgroundColor != null
            ? null
            : LinearGradient(
          colors: [appTheme.colorFF7600FD, appTheme.colorFF3B0E79],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        color: backgroundColor,
        borderRadius: borderRadius ?? _getDefaultBorderRadius(),
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.transparentCustom,
          shadowColor: appTheme.transparentCustom,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? _getDefaultBorderRadius(),
          ),
        ),
        child: isLoading
            ? SizedBox(
          width: loaderSize ?? 18,
          height: loaderSize ?? 18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: loaderColor ?? (textColor ?? appTheme.whiteCustom),
          ),
        )
            : childWidget ??
            Text(
              buttonText,
              style: TextStyleHelper.instance.bodyTextRoboto.copyWith(
                color: textColor ?? appTheme.whiteCustom,
                height: 1.21,
              ),
              textAlign: TextAlign.center,
            ),
      ),
    );
  }

  Widget _buildTextButton(String buttonText) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: padding ?? EdgeInsets.zero,
        ),
        child: isLoading
            ? SizedBox(
          width: loaderSize ?? 18,
          height: loaderSize ?? 18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: loaderColor ?? (textColor ?? appTheme.colorFF3B0E79),
          ),
        ) : Text(
          buttonText,
          style: TextStyleHelper.instance.bodyTextRoboto.copyWith(
            color: textColor ?? appTheme.colorFF3B0E79,
            height: 1.21,
          ),
        ),
      ),
    );
  }
  BorderRadius _getDefaultBorderRadius() {
    return BorderRadius.only(
      topRight: Radius.circular(16.h),
      bottomRight: Radius.circular(16.h),
    );
  }

  bool _getDefaultUppercase(CustomButtonVariant variant) {
    return variant == CustomButtonVariant.textOnly;
  }
}


class BackButtonWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isWhite;
  final double size;

  const BackButtonWidget({
    Key? key,
    this.onTap,
    this.isWhite = false,
    this.size = 24,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String iconPath = isWhite
        ? ImageConstant.imgArrowleftWhiteA700
        : ImageConstant.imgArrowleft;

    return GestureDetector(
      onTap: onTap ?? () => NavigatorService.goBack(),
      child: CustomImageView(
        imagePath: iconPath,
        height: size.h,
        width: size.h,
      ),
    );
  }
}
