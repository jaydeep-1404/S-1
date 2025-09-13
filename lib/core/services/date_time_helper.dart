import 'dart:async';
import 'dart:io';
import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class DateTimeHelper {

  /// Converts an ISO8601 string to a local date string with the given pattern
  static String isoToLocalDate(String? iso, {String pattern = 'd MMM y'}) {
    if (iso == null || iso.isEmpty) return '';
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    return DateFormat(pattern).format(local);
  }

  static String isoToDayMonthYear(String? iso) {
    if (iso == null || iso.isEmpty) return '';
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    return DateFormat('d MMM, y').format(local); // e.g. 18 Feb, 2003
  }

  static String isoToLocalHm(String? iso, {bool amPm = true}) {
    if (iso == null || iso.isEmpty) return '';
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    return DateFormat(amPm ? 'hh:mm a' : 'HH:mm').format(local);
  }

  static String isoToLocalHm24(String? iso) {
    if (iso == null || iso.isEmpty) return '';
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    return DateFormat('HH:mm').format(local);
  }

  static String isoToLongDateTime(String? iso) {
    if (iso == null || iso.isEmpty) return '';

    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';

    try {
      final date = DateTime.parse(normalized).toLocal();
      return DateFormat('MMMM d, y \'at\' h:mm a').format(date);
    } catch (e) {
      print('Failed to parse date: $e');
      return '';
    }
  }

  static String isoToLocalMonthDateYear(String? iso) {
    if (iso == null || iso.isEmpty) return '';
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    return DateFormat('MMMM d, y').format(local);
  }

  String formatDateWithDay(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return '';

    final date = DateTime.parse(isoDate).toLocal();
    final M = DateFormat('MMMM').format(date).toUpperCase();
    final D = date.day;
    final Y = date.year;
    final weekday = DateFormat('EEEE').format(date).toUpperCase();

    return '$M $D, $Y - $weekday';
  }

  /// Converts ISO string to "MMM d, EEE" format (e.g., Jul 12, Sat)
  static String isoToShortDateWithDay(String? iso) {
    if (iso == null || iso.isEmpty) return '';

    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final localDate = DateTime.parse(normalized).toLocal();

    return DateFormat('MMM d, EEE').format(localDate);
  }

  static int getDaysDifference(String? startIso, String? endIso) {
    if (startIso == null || startIso.isEmpty || endIso == null || endIso.isEmpty) {
      return 0;
    }

    final startHasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(startIso);
    final endHasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(endIso);

    final start = DateTime.parse(startHasOffset ? startIso : '${startIso}Z').toLocal();
    final end = DateTime.parse(endHasOffset ? endIso : '${endIso}Z').toLocal();

    return end.difference(start).inDays;
  }

  static bool isEndDatePassed(String? endIso) {
    if (endIso == null || endIso.isEmpty) return false;
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(endIso);
    final normalized = hasOffset ? endIso : '${endIso}Z';
    final endDate = DateTime.parse(normalized).toLocal();
    return DateTime.now().isAfter(endDate);
  }

  static String formatPlainTime(String? time24h) {
    if (time24h == null || time24h.isEmpty) return '';

    try {
      final hasSeconds = time24h.split(':').length == 3;
      final format = DateFormat(hasSeconds ? "HH:mm:ss" : "HH:mm");
      final parsed = format.parse(time24h);
      return DateFormat("h:mm a").format(parsed);
    } catch (_) {
      return time24h;
    }
  }

  /// Converts an ISO string to "MMM d, y" format (e.g., Jul 20, 2024)
  static String isoToShortMonthDayYear(String iso) {
    if (iso.isEmpty) return '';

    // Ensure ISO has Z if missing
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';

    try {
      final date = DateTime.parse(normalized).toLocal();
      return DateFormat('MMM d, y').format(date); // e.g., Jul 20, 2024
    } catch (e) {
      print('Failed to parse date: $e');
      return '';
    }
  }


  static String timeAgo(String? iso) {
    if (iso == null || iso.isEmpty) return '';

    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final date = DateTime.parse(normalized).toLocal();
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inSeconds < 60) return '${diff.inSeconds} seconds ago';
    if (diff.inMinutes < 60) return '${diff.inMinutes} minutes ago';
    if (diff.inHours < 24) return '${diff.inHours} hours ago';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return DateFormat('MMM d, y').format(date); // fallback for older dates
  }

  static String getGreeting({String? isoDate, String? userName}) {
    DateTime localTime;

    if (isoDate != null && isoDate.isNotEmpty) {
      final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(isoDate);
      final normalized = hasOffset ? isoDate : '${isoDate}Z';
      localTime = DateTime.parse(normalized).toLocal();
    } else {
      localTime = DateTime.now();
    }

    final hour = localTime.hour;
    String greeting;

    if (hour >= 5 && hour < 12) {
      greeting = 'Good Morning ☀️';
    } else if (hour >= 12 && hour < 17) {
      greeting = 'Good Afternoon 🌤️';
    } else if (hour >= 17 && hour < 21) {
      greeting = 'Good Evening 🌇';
    } else {
      greeting = 'Good Night 🌙';
    }

    if (userName != null && userName.isNotEmpty) {
      greeting += ', $userName';
    }

    return greeting;
  }
}


class CounterHelper {
  static Timer? _countdownTimer;

  static Duration getRemainingTimeFromIso(String? iso) {
    if (iso == null || iso.isEmpty) return Duration.zero;
    final hasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(iso);
    final normalized = hasOffset ? iso : '${iso}Z';
    final local = DateTime.parse(normalized).toLocal();
    final now = DateTime.now();
    return local.isBefore(now) ? Duration.zero : local.difference(now);
  }

  /// Countdown timer
  static void startCountdown({
    required String iso,
    required void Function(Duration remaining) onTick,
  }) {
    _countdownTimer?.cancel();
    Duration remaining = getRemainingTimeFromIso(iso);
    onTick(remaining);

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      remaining = getRemainingTimeFromIso(iso);
      if (remaining <= Duration.zero) {
        onTick(Duration.zero);
        timer.cancel();
      } else {
        onTick(remaining);
      }
    });
  }

  static void cancelCountdown() {
    _countdownTimer?.cancel();
  }
}


class CalendarService {
  static final DeviceCalendarPlugin _calendarPlugin = DeviceCalendarPlugin();
  static Calendar? _defaultCalendar;

  /// Initialize calendar and request permissions
  static Future<void> initCalendar(BuildContext context) async {
    final result = await _calendarPlugin.requestPermissions();
    if (!(result.data ?? false)) {
      _showSnackBar(context, "Calendar permission denied");
      return;
    }

    final calendarsResult = await _calendarPlugin.retrieveCalendars();
    if (calendarsResult.isSuccess && calendarsResult.data!.isNotEmpty) {
      _defaultCalendar = calendarsResult.data!.first;
    } else {
      _showSnackBar(context, "No calendar found.");
    }
  }

  /// Add an event if it does not already exist
  static Future<void> addEventIfNotExists({
    required BuildContext context,
    required String title,
    required String startIso,
    String? description,
    Duration tolerance = const Duration(seconds: 1),
    Duration? duration,
  }) async {
    if (_defaultCalendar == null) {
      await initCalendar(context);
      if (_defaultCalendar == null) return;
    }

    try {
      // Normalize ISO string
      final startHasOffset = RegExp(r'(Z|[+\-]\d{2}:?\d{2})$').hasMatch(startIso);
      final normalizedStart = startHasOffset ? startIso : '${startIso}Z';
      final startLocal = DateTime.parse(normalizedStart).toLocal();

      // Check for existing events
      final existing = await _calendarPlugin.retrieveEvents(
        _defaultCalendar!.id!,
        RetrieveEventsParams(
          startDate: startLocal.subtract(tolerance),
          endDate: startLocal.add(tolerance),
        ),
      );

      final alreadyExists = existing.data?.any((event) {
        final eventStart = event.start;
        return event.title == title &&
            eventStart != null &&
            (eventStart.difference(startLocal).abs() <= tolerance);
      }) ?? false;

      if (alreadyExists) {
        _showSnackBar(context, "Event already exists.");
        await _openCalendarAtTime(startLocal, context);
        return;
      }

      // Use default duration of 1 hour if none provided
      final eventDuration = duration ?? const Duration(hours: 1);
      final location = tz.getLocation('Asia/Kolkata');
      final tzStart = tz.TZDateTime.from(startLocal, location);
      final tzEnd = tzStart.add(eventDuration);

      // Create the event
      final event = Event(
        _defaultCalendar!.id,
        title: title,
        start: tzStart,
        end: tzEnd,
        description: description ?? "",
      );

      final result = await _calendarPlugin.createOrUpdateEvent(event);

      if (result!.isSuccess && result.data?.isNotEmpty == true) {
        // final platform = _getPlatformName();
        _showSnackBar(context, 'Event added');
      } else {
        // final platform = _getPlatformName();
        _showSnackBar(context, "Failed to create event");
      }
    } catch (e, stack) {
      debugPrint("CalendarService error: $e\n$stack");
      // _showSnackBar(context, "Error creating event: $e");
    }
  }

  /// Open the calendar app at a specific time
  static Future<void> _openCalendarAtTime(DateTime dateTime, BuildContext context) async {
    try {
      if (Platform.isAndroid) {
        final millis = dateTime.millisecondsSinceEpoch;
        final uri = Uri.parse('content://com.android.calendar/time/$millis');
        if (!await launchUrl(uri)) {
          // _showSnackBar(context, 'Could not launch calendar at time: $uri');
        }
      } else if (Platform.isIOS) {
        final uri = Uri.parse('calshow:${dateTime.millisecondsSinceEpoch / 1000}');
        if (!await launchUrl(uri)) {
          // _showSnackBar(context, 'Could not launch calendar: $uri');
        }
      } else {
        // _showSnackBar(context, 'Unsupported platform for calendar redirection');
      }
    } catch (e) {
      _showSnackBar(context, 'Failed to open calendar: $e');
    }
  }

  /// Show snack bar
  static void _showSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(content: Text(message), duration: const Duration(seconds: 4));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Helper to get calendar name
  // static String _getPlatformName() {
  //   final calendarName = _defaultCalendar?.name ?? "Unknown Calendar";
  //   final accountName = _defaultCalendar?.accountName ?? "";
  //   return accountName.isNotEmpty ? "$calendarName ($accountName)" : calendarName;
  // }
}

