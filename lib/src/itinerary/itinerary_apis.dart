
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/model/payloads/feedback_payload.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/model/payloads/rating_payload.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/model/responces/feedback_respnse_model.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/model/past_trips_model.dart';
import 'package:toastification/toastification.dart';
import '../../core/api/dio_api_service.dart';
import '../../core/consts/api_consts.dart';
import '../../core/enums/common_enums.dart';
import '../../core/services/local_storage_service.dart';
import '../../widgets/toasts.dart';
import 'itinerary_details/model/responces/rating_responce_model.dart';
import 'itinerary_timeline/model/trip_details_model.dart';

class PackagesRepository {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  /// get packages
  Future<List<PackagesListModel>> getTrips({
    required int page,
    required int itemsPerPage,
    String? searchQuery,
    PackageStatus? status,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        'page': page,
        'items_per_page': itemsPerPage,
        if (status != null) 'where[package_status]': status.value,
        if (searchQuery != null && searchQuery.trim().isNotEmpty) 'search': searchQuery.trim(),
      };

      final response = await _apiService.get<List<PackagesListModel>>(
        ApiEndpoints.getAllPackagesUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => PackagesListModel.fromJson(item)).toList();
          }
          return <PackagesListModel>[];
        },
      );

      return response.data ?? [];
    } catch (e) {
      return [];
    }
  }

  /// get trip details
  Future<PackageData?> getTripDetails({required String id}) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.get<PackageData>(
        '${ApiEndpoints.getAllPackagesUrl}/$id',
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) => PackageData.fromJson(json as Map<String, dynamic>),
      );

      if (response.data != null) {
        return response.data;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Create Rating
  Future<RatingData?> createRating(CreateRatingPayload payload) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.post<RatingData>(
        ApiEndpoints.ratingCreateUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        data: payload.toJson(),
        fromJsonT: (json) {
          return RatingData.fromJson(json as Map<String, dynamic>);
        },
      );

      callToastApiMsg(response.message, state: ToastificationType.success);
      return response.data;
    } catch (e, s) {
      print('Error in createRating: $e');
      print(s);
      return null;
    }
  }

  /// Submit Feedback
  Future<FeedbackResponseModel?> submitFeedback(SubmitFeedbackPayload payload) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.post<FeedbackResponseModel>(
        ApiEndpoints.feedbackCreateUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        data: payload.toJson(),
        fromJsonT: (json) {
          return FeedbackResponseModel.fromJson(json as Map<String, dynamic>);
        },
      );

      callToastApiMsg(response.message, state: ToastificationType.success);
      return response.data;
    } catch (e, s) {
      print('Error in createRating: $e');
      print(s);
      return null;
    }
  }

}
