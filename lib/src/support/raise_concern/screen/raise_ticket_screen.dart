import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';

import '../../../../core/app_export.dart';
import '../../../../widgets/custom_button.dart';
import '../provider/raise_ticket_provider.dart';
import '../widgets/bottomsheet.dart';

class RaiseTicketSrc extends StatelessWidget {
  const RaiseTicketSrc({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.read<RaiseTicketProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.initialize();
    });


    return Scaffold(
      backgroundColor: appTheme.gray100,
      appBar: _buildAppBar(context),
      body: Consumer<RaiseTicketProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.h),
                  child: Form(
                    key: provider.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSubjectField(provider, context),
                        SizedBox(height: 24.h),
                        _buildMessageField(provider, context),
                        SizedBox(height: 24.h),
                        _buildAttachFileSection(provider, context),
                        SizedBox(height: 24.h),
                        _buildEmailField(provider, context),
                        SizedBox(height: 24.h),
                        _buildPhoneField(provider, context),
                        SizedBox(height: 80.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomSheet: _buildSubmitButton(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context,) {
    return AppBar(
      backgroundColor: appTheme.gray100,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      title: Text(
        "raise_ticket_lbl".tr(context),
        style: TextStyle(
          fontSize: 20.fSize,
          fontWeight: FontWeight.w500,
          color: appTheme.colorFF1F2937,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildSubjectField(RaiseTicketProvider provider, BuildContext context) {
    return _buildRequiredTextFormField(
      label: "subject_lbl".tr(context),
      controller: provider.subjectCtrl,
      hintText: "subject_placeholder_lbl".tr(context),
      errorText: "subject_required_lbl".tr(context),
      maxLength: 50,
      inputFormatters: [
        LengthLimitingTextInputFormatter(80),
      ],
      validator: (value) => (value == null || value.trim().isEmpty) ? "subject_required_lbl".tr(context) : null,
    );
  }

  Widget _buildMessageField(RaiseTicketProvider provider, BuildContext context,) {
    return _buildRequiredTextFormField(
      label: "message_lbl".tr(context),
      controller: provider.messageCtrl,
      hintText: "message_placeholder_lbl".tr(context),
      errorText: "message_required_lbl".tr(context),
      maxLines: 5,
      maxLength: 200,
      validator: (value) => (value == null || value.trim().isEmpty) ? "message_required_lbl".tr(context) : null,
    );
  }

  Widget _buildEmailField(RaiseTicketProvider provider, BuildContext context,) {
    return _buildRequiredTextFormField(
      label: "email_lbl".tr(context),
      readOnly: true,
      controller: provider.emailCtrl,
      hintText: "email_placeholder_lbl".tr(context),
      errorText: "email_required_lbl".tr(context),
      keyboardType: TextInputType.emailAddress,
      maxLength: 60,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "email_required_lbl".tr(context);
        }
        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
          return "email_invalid_lbl".tr(context);
        }
        return null;
      },
    );
  }

  Widget _buildPhoneField(RaiseTicketProvider provider, BuildContext context,) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("phone_number_lbl".tr(context),
            style: TextStyle(
              fontSize: 14.fSize,
              fontWeight: FontWeight.w500,
              color: appTheme.colorFF1F2937,
            )),
        SizedBox(height: 8.h),
        TextFormField(
          controller: provider.phoneCtrl,
          keyboardType: TextInputType.phone,
          maxLength: 20,
          decoration: _inputDecoration("ticket_example_lbl".tr(context)),
          style: TextStyle(fontSize: 16.fSize, color: appTheme.colorFF4B5563),
        ),
      ],
    );
  }

  Widget _buildAttachFileSection(RaiseTicketProvider provider, BuildContext context,) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("attach_file_lbl".tr(context),
            style: TextStyle(
              fontSize: 14.fSize,
              fontWeight: FontWeight.w500,
              color: appTheme.colorFF374151,
            )),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            AttachmentBottomSheet.show(
              context,
              onCameraTap: () async {
                await provider.pickFromCamera();
              },
              onFileTap: () async {
                await provider.pickFromFile();
              },
            );
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.h,horizontal: 10.h),
            decoration: BoxDecoration(
              color: appTheme.white,
              border: Border.all(color: appTheme.gray400, width: 0.8.h),
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: appTheme.white,
                    border: Border.all(color: appTheme.colorFFD1D5DB, width: 1.h),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Text("choose_file_lbl".tr(context),
                      style: TextStyle(
                        fontSize: 14.fSize,
                        fontWeight: FontWeight.w500,
                        color: appTheme.colorFF374151,
                      )),
                ),
                SizedBox(height: 8.h),
                Text(
                  provider.selectedFileName ?? "file_restriction_lbl".tr(context),
                  style: TextStyle(
                    fontSize: provider.selectedFileName != null ? 14.fSize : 12.fSize,
                    color: appTheme.colorFF6B7280,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Consumer<RaiseTicketProvider>(builder: (context, provider, child) {
      return Container(
        width: double.infinity,
        color: appTheme.white,
        padding: EdgeInsets.all(16.h),
        child: CustomButton(
          text: "submit_ticket_lbl".tr(context),
          width: double.infinity,
          height: 44.h,
          variant: CustomButtonVariant.gradient,
          backgroundColor: appTheme.colorFF7C2D92,
          textColor: appTheme.white,
          fontSize: 16.fSize,
          fontWeight: FontWeight.w500,
          borderRadius: BorderRadius.circular(8.h),
          isLoading: provider.isLoading,
          onPressed: () => provider.handleSubmitTicket(context),
        ),
      );
    });
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 16.fSize, color: appTheme.gray400),
      filled: true,
      fillColor: appTheme.white,
      counterText: "",
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.h),
        borderSide: BorderSide(color: appTheme.gray400, width: 0.8.h),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.h),
        borderSide: BorderSide(color: appTheme.gray400, width: 0.8.h),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.h),
        borderSide: BorderSide(color: appTheme.colorFF7C3AED, width: 2.h),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 12.h),
    );
  }

  Widget _buildRequiredTextFormField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    required String errorText,
    bool? readOnly,
    int? maxLength,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label,
                style: TextStyle(
                  fontSize: 14.fSize,
                  fontWeight: FontWeight.w500,
                  color: appTheme.colorFF1F2937,
                )),
            SizedBox(width: 4.h),
            Text('*',
                style: TextStyle(
                  fontSize: 14.fSize,
                  color: appTheme.colorFFEF4444,
                )),
          ],
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          readOnly: readOnly ?? false,
          keyboardType: keyboardType,
          maxLength: maxLength ?? null,
          inputFormatters: inputFormatters,
          decoration: _inputDecoration(hintText),
          style: TextStyle(fontSize: 16.fSize, color: appTheme.colorFF4B5563),
          validator: validator,
        ),
      ],
    );
  }
}
