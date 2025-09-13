import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/notifications/models/notifications_model.dart';
import '../api/notification_apis.dart';

class NotificationsProvider extends ChangeNotifier {
  final NotificationApiRepo _notificationRepo = NotificationApiRepo();

  final List<NotificationModel> _notifications = [];
  final Map<String, List<NotificationModel>> _groupedNotifications = {};
  List<NotificationModel> get notifications => _notifications;
  Map<String, List<NotificationModel>> get groupedNotifications => _groupedNotifications;

  bool isLoading = false;
  bool isInitialLoading = true;
  bool hasMore = true;
  bool isRefreshing = false;
  bool isEmptyData = false;

  int _currentPage = 1;
  final int _pageSize = 10;

  /// Initialize data when screen opens
  Future<void> initialize() async {
    _currentPage = 1;
    hasMore = true;
    _notifications.clear();
    _groupedNotifications.clear();
    isInitialLoading = true;
    isEmptyData = false;
    notifyListeners();

    await _loadNotifications(page: _currentPage, resetList: true);

    isInitialLoading = false;
    notifyListeners();
  }

  /// Pull-to-refresh logic
  Future<void> refreshNotifications() async {
    isRefreshing = true;
    notifyListeners();

    _currentPage = 1;
    hasMore = true;
    _notifications.clear();
    _groupedNotifications.clear();

    await _loadNotifications(page: _currentPage, resetList: true);

    isRefreshing = false;
    notifyListeners();
  }

  /// Load next page for pagination
  Future<void> loadNextPage() async {
    if (isLoading || !hasMore) return;

    _currentPage++;
    await _loadNotifications(page: _currentPage);
  }

  /// Core loading method
  Future<void> _loadNotifications({required int page, bool resetList = false}) async {
    isLoading = true;
    notifyListeners();

    try {
      final pageData = await _notificationRepo.getNotifications(
        page: page,
        itemsPerPage: _pageSize,
      );

      if (pageData.isEmpty && page == 1) {
        isEmptyData = true;
      } else {
        isEmptyData = false;
      }

      if (pageData.length < _pageSize) {
        hasMore = false;
      }

      _notifications.addAll(pageData);
      _groupByDateCategory();
    } catch (e) {
      hasMore = false;
    }

    isLoading = false;
    notifyListeners();
  }


  Future<void> updateNotification(String id) async {
    try {
      final resp = await _notificationRepo.updateNotification(id: id);

      if (resp != null) {
        // Update in flat list
        final index = _notifications.indexWhere((n) => n.id == id);
        if (index != -1) {
          _notifications[index] = NotificationModel(
            id: _notifications[index].id,
            userId: _notifications[index].userId,
            title: _notifications[index].title,
            description: _notifications[index].description,
            dropOf: _notifications[index].dropOf,
            pickUp: _notifications[index].pickUp,
            event: _notifications[index].event,
            isRead: resp.isRead,
            createdAt: _notifications[index].createdAt,
          );
        }

        // Update in grouped list
        _groupedNotifications.forEach((category, list) {
          final index = list.indexWhere((n) => n.id == id);
          if (index != -1) {
            list[index] = NotificationModel(
              id: list[index].id,
              userId: list[index].userId,
              title: list[index].title,
              description: list[index].description,
              dropOf: list[index].dropOf,
              pickUp: list[index].pickUp,
              isRead: resp.isRead,
              createdAt: list[index].createdAt,
            );
          }
        });

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error marking notification as read: $e");
    }
  }

  /// Group notifications by date category
  void _groupByDateCategory() {
    _groupedNotifications.clear();
    for (final notif in _notifications) {
      final category = getNotificationCategory(notif.createdAt!.toIso8601String());
      _groupedNotifications.putIfAbsent(category, () => []).add(notif);
    }
  }

  /// Categorize notification as Today, Yesterday, or Earlier
  String getNotificationCategory(String dateTimeStr) {
    final DateTime notificationDate = DateTime.parse(dateTimeStr);
    final now = DateTime.now();

    if (_isSameDay(notificationDate, now)) {
      return "Today";
    } else if (_isSameDay(notificationDate, now.subtract(const Duration(days: 1)))) {
      return "Yesterday";
    } else {
      return "Earlier";
    }
  }

  bool _isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

}
