import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';

class PhoneNumberInput extends StatelessWidget {
  final String countryCode;
  final TextEditingController phoneCtrl;
  final bool isPhoneFocused;
  final Function(String) onCountryChanged;
  final Function(String) onPhoneChanged;
  final Function(bool) onPhoneFocusChanged;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;

  const PhoneNumberInput({
    super.key,
    required this.countryCode,
    required this.phoneCtrl,
    required this.isPhoneFocused,
    required this.onCountryChanged,
    required this.onPhoneChanged,
    required this.onPhoneFocusChanged,
    this.inputFormatters,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildCountryCodeField(),
        SizedBox(width: 8),
        _buildPhoneNumberField(),
      ],
    );
  }

  Widget _buildCountryCodeField() {
    return Container(
      height: 56,
      width: 79,
      decoration: BoxDecoration(
        border: Border.all(color: appTheme.colorFF90A4AE, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: TextFormField(
        initialValue: countryCode,
        keyboardType: TextInputType.phone,
        textAlign: TextAlign.center,
        maxLength: 5,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[+\d]')),
          FilteringTextInputFormatter.allow(RegExp(r'^\+?[0-9]*$')),
        ],
        onChanged: (value) {
          if (!value.startsWith('+')) {
            value = '+$value';
          }
          onCountryChanged(value);
        },
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
        style: TextStyleHelper.instance.title18Medium.copyWith(
          color: appTheme.colorFF2C3E50,
        ),
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    return Expanded(
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          border: Border.all(
            color: isPhoneFocused ? appTheme.colorFF7600FD : appTheme.colorFF90A4AE,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextFormField(
          controller: phoneCtrl,
          keyboardType: TextInputType.phone,
          maxLength: maxLength ?? 10,
          onChanged: onPhoneChanged,
          onTap: () => onPhoneFocusChanged(true),
          onFieldSubmitted: (_) => onPhoneFocusChanged(false),
          inputFormatters: inputFormatters ?? [],
          decoration: InputDecoration(
            hintText: '8487889331',
            hintStyle: TextStyleHelper.instance.title18Medium.copyWith(
              color: appTheme.colorFF90A4AE,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            counterText: '',
          ),
          style: TextStyleHelper.instance.title18Medium.copyWith(
            color: appTheme.colorFF2C3E50,
          ),
        ),
      ),
    );
  }
}

class ReferenceCodeInput extends StatelessWidget {
  final TextEditingController codeController;
  final bool isFocused;
  final Function(String) onCodeChanged;
  final Function(bool) onFocusChanged;

  const ReferenceCodeInput({
    super.key,
    required this.codeController,
    required this.isFocused,
    required this.onCodeChanged,
    required this.onFocusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(
          color: isFocused ? appTheme.colorFF7600FD : appTheme.colorFF90A4AE,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: codeController,
        keyboardType: TextInputType.phone,
        maxLength: 10,
        onChanged: onCodeChanged,
        onTap: () => onFocusChanged(true),
        onFieldSubmitted: (_) => onFocusChanged(false),
        decoration: InputDecoration(
          hintText: "enter_code_lbl".tr(context),
          hintStyle: TextStyleHelper.instance.title18Medium.copyWith(
            color: appTheme.colorFF90A4AE,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          counterText: '',
        ),
        style: TextStyleHelper.instance.title18Medium.copyWith(
          color: appTheme.colorFF2C3E50,
        ),
      ),
    );
  }
}

class OtpInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final int length;
  final void Function(String)? onChanged;
  final bool autoFocus;

  const OtpInputWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    this.length = 6,
    this.onChanged,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: length,
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      obscureText: false,
      animationType: AnimationType.none,
      autoDisposeControllers: false,
      autoFocus: autoFocus,
      hintCharacter: "-",
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(8),
        fieldHeight: 56,
        fieldWidth: 48,
        activeColor: appTheme.colorFF90A4AE,
        inactiveColor: appTheme.colorFF90A4AE,
        selectedColor: appTheme.colorFF7600FD,
        activeFillColor: appTheme.white,
        inactiveFillColor: appTheme.white,
        selectedFillColor: appTheme.white,
        borderWidth: 1,
        selectedBorderWidth: 1,
        inactiveBorderWidth: 1,
        errorBorderWidth: 1,
        disabledBorderWidth: 1,
        activeBorderWidth: 1,
      ),
      cursorColor: appTheme.colorFF2C3E50,
      textStyle: TextStyleHelper.instance.title18Medium.copyWith(
        color: appTheme.colorFF2C3E50,
      ),
      animationDuration: Duration(milliseconds: 0),
      enableActiveFill: true,
      onChanged: onChanged ?? (value) {},
    );
  }
}

class ResendOtpButton extends StatelessWidget {
  final String prefixText;
  final String resendText;
  final VoidCallback onResend;

  const ResendOtpButton({
    super.key,
    required this.prefixText,
    required this.resendText,
    required this.onResend,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyleHelper.instance.body14Regular.copyWith(
          color: appTheme.colorFF33415C,
          height: 1.14,
        ),
        children: [
          TextSpan(
            text: prefixText,
            style: TextStyleHelper.instance.body14Regular.copyWith(
              color: appTheme.colorFF33415C,
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: onResend,
              child: Text(
                resendText,
                style: TextStyleHelper.instance.body14SemiBold.copyWith(
                  color: appTheme.colorFF33415C,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomToggleButton extends StatelessWidget {
  final SignInToggleType selectedType;
  final Function(SignInToggleType) onChanged;

  const CustomToggleButton({
    Key? key,
    required this.selectedType,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: appTheme.colorFFF5F5F5,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: SignInToggleType.values.map((type) {
          final isSelected = selectedType == type;
          final label = type == SignInToggleType.mobileNumber ? "mobile_number_lbl".tr(context) : "reference_code_lbl".tr(context);
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(type),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? appTheme.colorFF3B0E79 : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

