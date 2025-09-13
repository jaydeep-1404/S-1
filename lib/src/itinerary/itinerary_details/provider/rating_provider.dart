import 'dart:io';

// import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/Global_apis/apis/file_upload_apis.dart';
import 'package:toastification/toastification.dart';
import '../../../../core/enums/common_enums.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../widgets/toasts.dart';
import '../../itinerary_apis.dart';
import '../model/payloads/rating_payload.dart';


class RatingProvider extends ChangeNotifier {
  final PackagesRepository _repository = PackagesRepository();
  final FileUploadRepo _fileUploadRepo = FileUploadRepo();

  FeedbackOption _selectedOption = FeedbackOption.veryGood;
  String _description = '';
  // PlatformFile? _selectedFile;
  bool _isLoading = false;

  FeedbackOption get selectedOption => _selectedOption;
  String get description => _description;
  // PlatformFile? get selectedFile => _selectedFile;
  bool get isLoading => _isLoading;

  void setOption(FeedbackOption option) {
    _selectedOption = option;
    notifyListeners();
  }

  void setDescription(String text) {
    _description = text;
    notifyListeners();
  }

  // void setFile(PlatformFile? file) {
  //   _selectedFile = file;
  //   notifyListeners();
  // }

  /// 📸 Pick file from Camera
  Future<void> pickFromCamera() async {
    // final ImagePicker picker = ImagePicker();
    //
    // try {
    //   final XFile? pickedImage = await picker.pickImage(
    //     source: ImageSource.camera,
    //     imageQuality: 80,
    //   );
    //   if (pickedImage != null) {
    //     final file = File(pickedImage.path);
    //     final fileSizeInMb = file.lengthSync() / (1024 * 1024);
    //
    //     if (fileSizeInMb > 10) {
    //       callToast("File size exceeds 10 MB", state: ToastificationType.error);
    //       return;
    //     }
    //
    //     // Use PlatformFile for consistency
    //     _selectedFile = PlatformFile(
    //       name: pickedImage.name,
    //       path: pickedImage.path,
    //       size: file.lengthSync(),
    //     );
    //     notifyListeners();
    //   }
    // } catch (e) {
    //   debugPrint("Camera pick error: $e");
    // }
  }

  /// 📂 Pick file from storage
  Future<void> pickFromFile() async {
    // FilePickerResult? result = await FilePicker.platform.pickFiles(
    //   type: FileType.any,
    // );
    //
    // if (result != null && result.files.isNotEmpty) {
    //   final file = File(result.files.single.path!);
    //   final fileSizeInMb = file.lengthSync() / (1024 * 1024);
    //
    //   if (fileSizeInMb > 10) {
    //     callToast("File size exceeds 10 MB", state: ToastificationType.error);
    //     return;
    //   }
    //
    //   _selectedFile = result.files.single; // Directly assign PlatformFile
    //   notifyListeners();
    // }
  }

  Future<void> submitRating(String tourId) async {
    final userId = await PrefUtils().getString(PrefKeys.userId);

    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      String? fileUrl = "";
      // if (_selectedFile != null && _selectedFile!.path != null) {
      //   final file = File(_selectedFile!.path!);
      //   final response = await _fileUploadRepo.uploadFile(file: file);
      //   fileUrl = response.data?.id;
      // }

      await _repository.createRating(CreateRatingPayload(
        customerId: userId ?? "",
        tourId: tourId,
        rating: _mapOptionToRating(_selectedOption),
        comments: _description.trim(),
        image: fileUrl,
      ));

      NavigatorService.goBack();
      clearData();
    } catch (e, s) {
      debugPrint('Error in createRating: $e\n$s');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  _mapOptionToRating(FeedbackOption option) {
    switch (option) {
      case FeedbackOption.bad:
        return "bad";
      case FeedbackOption.good:
        return "good";
      case FeedbackOption.veryGood:
        return "very_good";
    }
  }

  void clearData() {
    _selectedOption = FeedbackOption.veryGood;
    _description = '';
    // _selectedFile = null;
    _isLoading = false;
    notifyListeners();
  }
}

/*class RatingProvider extends ChangeNotifier {
  final PackagesRepository _repository = PackagesRepository();

  int _selectedRating = 0;
  bool _isLoading = false;
  String _description = '';

  int get selectedRating => _selectedRating;
  bool get isLoading => _isLoading;
  String get description => _description;

  void setRating(int rating) {
    _selectedRating = rating;
    notifyListeners();
  }

  void setDescription(String text) {
    _description = text;
    notifyListeners();
  }

  Future<void> submitRating(String tourId) async {
    final userId = await PrefUtils().getString(PrefKeys.userId);

    if (_selectedRating == 0 || _isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.createRating(CreateRatingPayload(
        customerId: userId ?? "",
        tourId: tourId,
        rating: _selectedRating,
        comments: _description,
      ));
      NavigatorService.goBack();
    } catch (e, s) {
      debugPrint('Error in createRating: $e\n$s');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}*/
