import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/apis/support_ticket_apis.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/models/support_tickets_model.dart';
import '../model/ticket_conversatio_model.dart';
import '../model/ticket_detail_model.dart';
import '../model/timeline_item_model.dart';

class TicketDetailProvider extends ChangeNotifier {
  final FreshdeskService _freshdeskService = FreshdeskService();

  SupportTicketsModel? ticketDetail;
  List<TicketConversationModel> conversations = [];
  bool isSendingReply = false;
  TextEditingController msgCtrl = TextEditingController();
  String message = '';
  bool isLoading = false;

  // Dispose the controller
  @override
  void dispose() {
    msgCtrl.dispose();
    super.dispose();
  }

  Future<void> fetchData(int ticketId) async {
    isLoading = true;
    notifyListeners();

    try {
      await Future.wait([
        fetchTicket(ticketId),
        fetchConversations(ticketId),
      ]);
    } catch (e) {
      print("Error fetching data: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


  // Update message input
  void updateMessage(String value) {
    message = value;
    notifyListeners();
  }

  // Clear message input
  Future<void> sendMessage(ticketId) async {
      await sendReply(ticketId);
  }

  // Fetch ticket details
  Future<void> fetchTicket(int ticketId) async {
    try {
      final Map<String, dynamic> data = await _freshdeskService.getTicket(ticketId);
      ticketDetail = SupportTicketsModel.fromJson(data);
    } catch (e) {
      ticketDetail = null;
    } finally {
      notifyListeners();
    }
  }

  // Fetch ticket conversations as list
  Future<void> fetchConversations(int ticketId) async {
    try {
      final List<dynamic> data = await _freshdeskService.getTicketConversations(ticketId);

      conversations = data
          .map((e) => TicketConversationModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      conversations = [];
    } finally {
      notifyListeners();
    }
  }


  Future<void> sendReply(int ticketId) async {
    if (msgCtrl.text.trim().isEmpty) return;
    isSendingReply = true;
    notifyListeners();

    try {
      final payload = {
        "body": msgCtrl.text.trim(),
      };
      await _freshdeskService.addReply(ticketId, payload);
      msgCtrl.clear();
      message = '';
      await fetchConversations(ticketId);
    } catch (e) {
    } finally {
      isSendingReply = false;
      notifyListeners();
    }
  }


}

