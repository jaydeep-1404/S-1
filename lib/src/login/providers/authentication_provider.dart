import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/flavors.dart';
import 'package:sufalamtech_s_application_2/src/login/apis/login_apis.dart';
import 'package:sufalamtech_s_application_2/src/login/models/payloads/sign_in_payloads.dart';
import 'package:sufalamtech_s_application_2/widgets/toasts.dart';
import 'package:toastification/toastification.dart';
import '../../../core/services/local_storage_service.dart';
import '../models/authentication_model.dart';
import '../models/responces/login_resp.dart';

class AuthProvider extends ChangeNotifier {
  AuthenticationModel authModel = AuthenticationModel();
  TextEditingController phoneCtrl = TextEditingController();
  TextEditingController referenceCodeCtrl = TextEditingController();
  SignInToggleType _selectedToggle = SignInToggleType.mobileNumber;
  SignInToggleType get toggle => _selectedToggle;
  FocusNode otpFocusNode = FocusNode();
  bool isReferenceFocused = false;
  bool isOtpLoading = false;
  bool isAuthVerifyLoading = false;
  TextEditingController otpCtrl = TextEditingController();
  final PrefUtils _storage = PrefUtils();

  Timer? _timer;
  bool isOtpComplete = false;
  final authRepo = AuthRepository();

  AuthProvider() {
    _initialize();
  }

  void _initialize() {
    phoneCtrl.text = authModel.phoneNumber ?? '';
    otpCtrl.addListener(_onOtpChanged);
  }

  Future<bool> sendOtp() async {
    isOtpLoading = true;
    notifyListeners();

    try {
      await authRepo.sendOtp(SendOtpPayload(
        countryCode: authModel.countryCode,
        phone: authModel.phoneNumber?.trim(),
        type: FlavorConfig.role,
      ));

      isOtpLoading = false;
      notifyListeners();
      _startTimer();
      return true;
    } catch (e) {
      return false;
    } finally {
      isOtpLoading = false;
      notifyListeners();
    }
  }


  Future<bool> verifyOtp() async {
    if (_validateOtp()){
      isAuthVerifyLoading = true;
      notifyListeners();

      try {
        final res = await authRepo.verifyOtp(VerifyOtpPayload(
          countryCode: authModel.countryCode,
          phone: authModel.phoneNumber?.trim(),
          otp: authModel.otpDigits?.trim(),
        ));

        isAuthVerifyLoading = false;
        notifyListeners();
        saveData(res);

        return true;
      } catch (e) {
        return false;
      } finally {
        isAuthVerifyLoading = false;
        notifyListeners();
      }
    }
    return false;
  }

  saveData(VerifyOtpResponse res) async {
    await _storage.setString(PrefKeys.userId, res.user.id);
    await _storage.setString(PrefKeys.userRole, res.user.role);
    await _storage.setString(PrefKeys.userRoleId, res.user.role_id);
    await _storage.setString(PrefKeys.userEmailId, res.user.email);
    await _storage.setString(PrefKeys.accessToken, res.accessToken);
    await _storage.setString(PrefKeys.refreshToken, res.refreshToken);
    await _storage.setBool(PrefKeys.isLoggedIn, true);
    await AppSessionService().init();

    NavigatorService.pushNamedAndRemoveUntil(AppRoutes.mainSrc);
    clear();

    return true;
  }


  void setToggle(SignInToggleType newToggle) {
    if (_selectedToggle != newToggle) {
      _selectedToggle = newToggle;
      notifyListeners();
    }
  }

  void onCountryChanged(String code) {
    authModel.countryCode = code;
    notifyListeners();
  }

  void onPhoneChanged(String value) {
    authModel.phoneNumber = value;
    notifyListeners();
  }

  void onOtpChanged(String code) {
    authModel.otpDigits = code;
    notifyListeners();
  }


  void onPhoneNumberFocusChanged(bool isFocused) {
    authModel.isPhoneFocused = isFocused;
    notifyListeners();
  }

  void _onOtpChanged() {
    String otp = otpCtrl.text.trim();
    bool previousComplete = isOtpComplete;

    isOtpComplete = otp.length == 6 && RegExp(r'^[0-9]{6}$').hasMatch(otp);

    if (previousComplete != isOtpComplete) {
      notifyListeners();
    }
  }

  void onReferenceCodeChanged(String value) {
    authModel.referenceCode = value;
    notifyListeners();
  }

  void onReferenceFocusChanged(bool isFocused) {
    isReferenceFocused = isFocused;
    notifyListeners();
  }

  void resendCode() {
    sendOtp();
    notifyListeners();
  }

  void _startTimer() {
    otpCtrl.clear();
    _timer?.cancel();

    authModel.timer = 30;
    _timer = Timer.periodic(Duration(seconds: 1), (t) {
      if ((authModel.timer ?? 0) > 0) {
        authModel.timer = (authModel.timer ?? 0) - 1;
        notifyListeners();
      } else {
        t.cancel();
      }
    });
  }

  void onContinueButton() async {

    if (_selectedToggle == SignInToggleType.mobileNumber) {
      if (!_validatePhone()) return;
      if (await sendOtp()) {
        NavigatorService.pushNamed(AppRoutes.authVerifySrc);
      }
    }
    else if (_selectedToggle == SignInToggleType.referenceCode) {
      if (!_validateReferenceCode()) return;
      if (await sendOtp()) {
        NavigatorService.pushNamed(AppRoutes.authVerifySrc);
      }
    }
  }

  bool _validatePhone() {
    final phone = authModel.phoneNumber?.trim() ?? '';
    final code = authModel.countryCode?.trim() ?? '';

    if (code.trim().isEmpty || code.trim() == '+') {
      callToast("Please select your country code",state: ToastificationType.error);
      return false;
    }

    if (phone.isEmpty) {
      callToast("Please enter your mobile number",state: ToastificationType.error);
      return false;
    }

    return true;
  }

  bool _validateReferenceCode() {
    final ref = authModel.referenceCode?.trim() ?? '';

    if (ref.isEmpty) {
      callToast("Please enter your reference code",state: ToastificationType.error);
      return false;
    }

    return true;
  }

  bool _validateOtp() {
    final otp = otpCtrl.text.trim();

    if (otp.length != 6) {
      callToast("Please enter the complete 6-digit OTP",state: ToastificationType.error);
      return false;
    }

    return true;
  }


  void clear() {
    phoneCtrl.clear();
    otpCtrl.clear();
    referenceCodeCtrl.clear();
    authModel = AuthenticationModel();
    _selectedToggle = SignInToggleType.mobileNumber;
    isReferenceFocused = false;
    isOtpLoading = false;
    isAuthVerifyLoading = false;
    isOtpComplete = false;
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  @override
  void dispose() {
    phoneCtrl.dispose();
    otpCtrl.dispose();
    otpFocusNode.dispose();
    _timer?.cancel();
    super.dispose();
  }

}
