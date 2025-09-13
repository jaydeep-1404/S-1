import 'dart:io';

import 'package:dio/dio.dart';
// import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/apis/support_ticket_apis.dart';
import 'package:sufalamtech_s_application_2/widgets/toasts.dart';
import 'package:toastification/toastification.dart';
import '../../../global_apis/apis/profile_api.dart';
import '../model/raise_ticket_model.dart';

class RaiseTicketProvider extends ChangeNotifier {
  RaiseTicketModel raiseTicketModel = RaiseTicketModel();
  final _repository = ProfileApiRepository();
  TextEditingController subjectCtrl = TextEditingController();
  TextEditingController messageCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController phoneCtrl = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;
  String? selectedFileName;
  String? selectedFilePath;

  final FreshdeskService _freshdeskService = FreshdeskService();

  @override
  void dispose() {
    subjectCtrl.dispose();
    messageCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }

  void initialize() {
    clearForm();
    fetchProfile();
  }

  Future<void> pickFromCamera() async {
    // final ImagePicker _picker = ImagePicker();

    try {
      // final XFile? pickedImage = await _picker.pickImage(
      //   source: ImageSource.camera,
      //   imageQuality: 80,
      // );
      // if (pickedImage != null) {
      //   final file = File(pickedImage.path);
      //   final fileSizeInMb = file.lengthSync() / (1024 * 1024);
      //   if (fileSizeInMb > 10) {
      //     callToast("File size exceeds 10 MB",state: ToastificationType.error);
      //     return;
      //   }
      //
      //   selectedFileName = pickedImage.name;
      //   selectedFilePath = pickedImage.path;
      //   notifyListeners();
      // }
    } catch (e) {
      print("Camera pick error: $e");
    }
  }

  Future<void> pickFromFile() async {
    // FilePickerResult? result = await FilePicker.platform.pickFiles(
    //   type: FileType.any,
    // );
    //
    // if (result != null && result.files.isNotEmpty) {
    //   final file = File(result.files.single.path!);
    //   final fileSizeInMb = file.lengthSync() / (1024 * 1024);
    //   if (fileSizeInMb > 10) {
    //     callToast("File size exceeds 10 MB",state: ToastificationType.error);
    //     return;
    //   }
    //
    //   selectedFileName = result.files.single.name;
    //   selectedFilePath = result.files.single.path;
    //   raiseTicketModel.attachedFile = selectedFileName;
    //   notifyListeners();
    // }
  }

  Future<void> handleSubmitTicket(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading = true;
      notifyListeners();

      try {

        final formData = FormData.fromMap({
          "subject": subjectCtrl.text.trim(),
          "description": messageCtrl.text.trim(),
          "email": emailCtrl.text.trim(),
          "phone": phoneCtrl.text.trim(),
          "priority": 1,
          "status": 2,
          if (selectedFilePath != null)
            "attachments[]": await MultipartFile.fromFile(
              selectedFilePath!,
              filename: selectedFilePath!.split("/").last,
            ),
        });

        await _freshdeskService.createTicket(formData);

        isLoading = false;
        notifyListeners();

        callToast("Ticket created successfully!",state: ToastificationType.success);
        NavigatorService.goBack();
        clearForm();
      } catch (e, stackTrace) {
        isLoading = false;
        notifyListeners();

        debugPrint("Failed to submit ticket: $e");
        debugPrint(stackTrace.toString());
        callToast("Failed to submit ticket. Please try again.",state: ToastificationType.error);
      }
    }
  }

  Future<void> fetchProfile() async {
    notifyListeners();
    try {
      final result = await _repository.getProfile();
      if (result.email.toString().isNotEmpty){
        emailCtrl.text = result.email ?? "";
      } else {
        emailCtrl.text = "";
      }
      if (result.phone.toString().isNotEmpty){
        phoneCtrl.text = "${result.countryCode}${result.phone}" ?? "";
      } else {
        phoneCtrl.text = "";
      }

    } catch (e) {
    } finally {
      notifyListeners();
    }
  }

  void clearForm() {
    subjectCtrl.clear();
    messageCtrl.clear();
    emailCtrl.clear();
    phoneCtrl.clear();
    selectedFileName = null;
    selectedFilePath = null;
    raiseTicketModel = RaiseTicketModel();
    isLoading = false;
    notifyListeners();
  }
}
