import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/login/widgets/common_widgets.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../providers/authentication_provider.dart';
import '../../../core/app_export.dart';

class AuthenticationSrc extends StatelessWidget {
  const AuthenticationSrc({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Consumer<AuthProvider>(
          builder: (context, provider, child) {
            return Stack(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgVeniceCanelBackground,
                  height: size.height,
                  width: size.width,
                  fit: BoxFit.fill,
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: appTheme.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.h)),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 25.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "sign_in_lbl".tr(context),
                          style: TextStyleHelper.instance.title20SemiBold.copyWith(
                            color: appTheme.colorFF2C3E50,
                          ),
                        ),
                        SizedBox(height: 32.h),
                        // CustomToggleButton(
                        //   selectedType: provider.toggle,
                        //   onChanged: (type) {
                        //     provider.setToggle(type);
                        //   },
                        // ),
                        // SizedBox(height: 24.h),
                        if (provider.toggle == SignInToggleType.mobileNumber)...[
                          _buildPhoneInput(provider, context),
                        ],
                        if (provider.toggle == SignInToggleType.referenceCode)...[
                          _buildReferenceInput(provider, context),
                        ],
                        SizedBox(height: 24.h),
                        _buildContinueButton(provider, context),
                      ],
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }

  _buildPhoneInput(AuthProvider provider, context){
    return PhoneNumberInput(
      countryCode: provider.authModel.countryCode ?? '+91',
      phoneCtrl: provider.phoneCtrl,
      isPhoneFocused: provider.authModel.isPhoneFocused ?? false,
      onCountryChanged: provider.onCountryChanged,
      onPhoneChanged: provider.onPhoneChanged,
      onPhoneFocusChanged: provider.onPhoneNumberFocusChanged,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d+]')),
      ],
      maxLength: provider.authModel.countryCode == '+91' ? 10 : 20,
    );
  }

  _buildReferenceInput(AuthProvider provider, BuildContext context) {
    return ReferenceCodeInput(
      codeController: provider.referenceCodeCtrl,
      isFocused: provider.isReferenceFocused,
      onCodeChanged: provider.onReferenceCodeChanged,
      onFocusChanged: provider.onReferenceFocusChanged,
    );
  }

  _buildContinueButton(AuthProvider provider, context){
    return CustomButton(
      text: "continue_lbl".tr(context),
      variant: CustomButtonVariant.gradient,
      width: double.infinity,
      height: 56.h,
      fontSize: 16.fSize,
      fontWeight: FontWeight.w500,
      borderRadius: BorderRadius.circular(8),
      isLoading: provider.isOtpLoading,
      onPressed: () {
        FocusScope.of(context).unfocus();
        provider.onContinueButton();
      },
    );
  }
}


