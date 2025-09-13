import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/models/responces/profile_data_model.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/models/support_tickets_model.dart';
import '../../../global_apis/apis/profile_api.dart';
import '../apis/support_ticket_apis.dart';

class RecentTicketsProvider extends ChangeNotifier {
  final List<SupportTicketsModel> _allTickets = [];
  final List<SupportTicketsModel> _visibleTickets = [];

  bool isLoading = false;
  bool isInitialLoading = true;
  bool hasMore = true;

  final int _pageSize = 10;
  int _currentPage = 1;

  final FreshdeskService _freshdeskService = FreshdeskService();
  final _repository = ProfileApiRepository();
  ProfileDataModel? profile;
  List<SupportTicketsModel> get supportTickets => _visibleTickets;

  /// Initialize and load first page
  Future<void> initialize() async {
    isInitialLoading = true;
    _allTickets.clear();
    _visibleTickets.clear();
    _currentPage = 1;
    hasMore = true;

    try {
      await fetchProfile();
      await _fetchAllTicketsFromApi();
      _loadPage(page: _currentPage);
      notifyListeners();
    } finally {
      isInitialLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    _allTickets.clear();
    _visibleTickets.clear();
    _currentPage = 1;
    hasMore = true;
    notifyListeners();

    await initialize();
  }

  /// Load next page when user scrolls
  Future<void> loadNextPage() async {
    if (isLoading || !hasMore) return;

    _currentPage++;
    _loadPage(page: _currentPage);
  }

  /// Fetch all tickets from API once
  Future<void> _fetchAllTicketsFromApi() async {
    isLoading = true;
    notifyListeners();

    try {
      final List<dynamic> data = await _freshdeskService.getAllTickets(email: profile?.email);
      final tickets = data.map((json) => SupportTicketsModel.fromJson(json)).toList();
      _allTickets.addAll(tickets);
    } catch (e) {
      debugPrint("Error fetching tickets: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  /// Load a page from the full ticket list
  void _loadPage({required int page}) {
    final startIndex = (page - 1) * _pageSize;
    final endIndex = startIndex + _pageSize;

    if (startIndex >= _allTickets.length) {
      hasMore = false;
      return;
    }

    final newItems = _allTickets.sublist(
      startIndex,
      endIndex > _allTickets.length ? _allTickets.length : endIndex,
    );

    _visibleTickets.addAll(newItems);

    if (_visibleTickets.length >= _allTickets.length) {
      hasMore = false;
    }

    notifyListeners();
  }

  Future<void> fetchProfile() async {
    notifyListeners();
    try {
      final result = await _repository.getProfile();
      profile = result;
    } catch (e) {
    } finally {
      notifyListeners();
    }
  }

  void onTicketTap(SupportTicketsModel ticket) {
    NavigatorService.pushNamed(AppRoutes.ticketDetailSrc, arguments: ticket.id);
  }

  void onNewTicketTap() {
    NavigatorService.pushNamed(AppRoutes.raiseTicketSrc);
  }

  void resetState() {
    _allTickets.clear();
    _visibleTickets.clear();
    isLoading = false;
    hasMore = true;
    _currentPage = 1;
    profile = null;
    notifyListeners();
  }

}
