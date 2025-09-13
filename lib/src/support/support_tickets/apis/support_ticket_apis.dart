import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';

class FreshdeskService {
  final Dio _dio;

  FreshdeskService()
      : _dio = Dio(
    BaseOptions(
      baseUrl: FreshChatConsts.supportDomain,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Basic ${base64Encode(utf8.encode('${FreshChatConsts.apiKeyForTickets}:X'))}',
      },
    ),
  );

  /// Fetch all tickets
  Future<List<dynamic>> getAllTickets({String? email}) async {
    List<dynamic> allTickets = [];
    int page = 1;
    const int perPage = 100;

    while (true) {
      final response = await _dio.get(
        '/tickets',
        queryParameters: {
          'per_page': perPage,
          'page': page,
          'email': email,
        },
      );

      if (response.statusCode == 200) {
        final tickets = response.data as List<dynamic>;
        if (tickets.isEmpty) break;
        allTickets.addAll(tickets);
        page++;
      } else {
        throw Exception('Failed to fetch tickets: ${response.statusCode} - ${response.data}');
      }
    }
    return allTickets;
  }

  /// Get specific ticket by ID
  Future<Map<String, dynamic>> getTicket(int ticketId) async {
    final response = await _dio.get('/tickets/$ticketId');
    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to fetch ticket: ${response.statusCode} - ${response.data}');
    }
  }

  Future<List<dynamic>> getTicketConversations(int ticketId) async {
    try {
      final response = await _dio.get('/tickets/$ticketId/conversations');

      if (response.statusCode == 200) {
        return response.data as List<dynamic>;
      } else {
        throw Exception('Failed to fetch conversations: ${response.statusCode} - ${response.data}');
      }
    } on DioException catch (e) {
      throw Exception('Error fetching conversations: ${e.response?.data ?? e.message}');
    }
  }

  /// Create a new ticket
  Future<Map<String, dynamic>> createTicket(FormData payload) async {
    try {
      final response = await _dio.post(
        '/tickets',
        data: payload,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
            "Authorization": "Basic ${base64Encode(utf8.encode("${FreshChatConsts.apiKeyForTickets}:X"))}",
          },
        ),
      );

      if (response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception('Failed to create ticket: ${response.statusCode} - ${response.data}',);
      }
    } on DioException catch (e) {
      throw Exception('Error creating ticket: ${e.response?.data ?? e.message}');
    }
  }


  /// Update a ticket
  Future<Map<String, dynamic>> updateTicket(int ticketId, Map<String, dynamic> payload) async {
    final response = await _dio.put('/tickets/$ticketId', data: jsonEncode(payload));
    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to update ticket: ${response.statusCode} - ${response.data}');
    }
  }

  /// Delete a ticket
  Future<void> deleteTicket(int ticketId) async {
    final response = await _dio.delete('/tickets/$ticketId');
    if (response.statusCode != 204) {
      throw Exception('Failed to delete ticket: ${response.statusCode} - ${response.data}');
    }
  }

  /// Reply to a ticket
  Future<Map<String, dynamic>> addReply(int ticketId, Map<String, dynamic> payload) async {
    final response = await _dio.post('/tickets/$ticketId/reply', data: jsonEncode(payload));
    if (response.statusCode == 201) {
      return response.data;
    } else {
      throw Exception('Failed to add reply: ${response.statusCode} - ${response.data}');
    }
  }

  /// Add a private note to a ticket
  Future<Map<String, dynamic>> addNote(int ticketId, Map<String, dynamic> payload) async {
    final response = await _dio.post('/tickets/$ticketId/notes', data: jsonEncode(payload));
    if (response.statusCode == 201) {
      return response.data;
    } else {
      throw Exception('Failed to add note: ${response.statusCode} - ${response.data}');
    }
  }
}
