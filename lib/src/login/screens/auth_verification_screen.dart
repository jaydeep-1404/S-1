import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/login/widgets/common_widgets.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../providers/authentication_provider.dart';

class AuthVerifySrc extends StatelessWidget {
  const AuthVerifySrc({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          CustomImageView(
            imagePath: ImageConstant.imgVeniceCanelBackground,
            height: size.height,
            width: size.width,
            fit: BoxFit.fill,
          ),

          // Verification Form Container
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: appTheme.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.h),
                  topRight: Radius.circular(16.h),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 25.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title
                  Text(
                    "verify_login_lbl".tr(context),
                    style: TextStyleHelper.instance.title20SemiBold.copyWith(
                      color: appTheme.colorFF2C3E50,
                      height: 1.2,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // OTP Input Fields
                  OtpInputWidget(
                    controller: provider.otpCtrl,
                    focusNode: provider.otpFocusNode,
                    onChanged: provider.onOtpChanged,
                  ),

                  SizedBox(height: 32.h),

                  // Resend Code Section
                  ResendOtpButton(
                    prefixText: "didn't_receive_lbl".tr(context),
                    resendText: "resend_code_lbl".tr(context),
                    onResend: (provider.authModel.timer ?? 0) > 0 ? () {} : () => provider.resendCode(),
                  ),
                  SizedBox(height: 8.h),

                  // Timer
                  if ((provider.authModel.timer ?? 0) > 0)
                    Text(
                      '${provider.authModel.timer}s',
                      style: TextStyleHelper.instance.body14Regular.copyWith(
                        color: appTheme.colorFF33415C,
                        height: 1.14,
                      ),
                    ) else SizedBox.shrink(),

                  SizedBox(height: 32.h),

                  // Login Button
                  CustomButton(
                    text: "login_lbl".tr(context),
                    variant: CustomButtonVariant.gradient,
                    width: double.infinity,
                    height: 56.h,
                    borderRadius: BorderRadius.circular(8),
                    isLoading: provider.isAuthVerifyLoading,
                    onPressed: () async {
                      await provider.verifyOtp();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}