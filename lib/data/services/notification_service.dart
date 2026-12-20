import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/profile_model.dart';
import 'age_calculator_service.dart';

class NotificationService {
  NotificationService({
    FlutterLocalNotificationsPlugin? plugin,
    AgeCalculatorService? ageCalculator,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
       _ageCalculator = ageCalculator ?? AgeCalculatorService();

  static const _channelId = 'birthday_reminders';
  static const _channelName = 'Birthday reminders';

  final FlutterLocalNotificationsPlugin _plugin;
  final AgeCalculatorService _ageCalculator;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    const android = AndroidInitializationSettings('@drawable/ic_notification');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: 'Annual birthday reminders for saved profiles.',
      importance: Importance.high,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    _initialized = true;
  }

  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final androidGranted = await android?.requestNotificationsPermission();

    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    final iosGranted = await ios?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );

    return (androidGranted ?? true) && (iosGranted ?? true);
  }

  Future<void> scheduleBirthdayReminder(PersonProfile profile) async {
    if (!profile.reminderEnabled) {
      await cancelBirthdayReminder(profile.id);
      return;
    }

    final next = _ageCalculator.nextBirthday(profile.birthDate);
    var scheduled = tz.TZDateTime(
      tz.local,
      next.year,
      next.month,
      next.day,
      9,
    );
    final now = tz.TZDateTime.now(tz.local);
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    final displayName = profile.name.trim().isEmpty
        ? 'someone special'
        : profile.name.trim();

    await _plugin.zonedSchedule(
      _idFor(profile.id),
      'Birthday reminder',
      'Today is $displayName\'s birthday. Wish them well!',
      scheduled,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: 'Annual birthday reminders for saved profiles.',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }

  Future<void> cancelBirthdayReminder(String profileId) async {
    await _plugin.cancel(_idFor(profileId));
  }

  Future<void> rescheduleAll(
    Iterable<PersonProfile> profiles, {
    required bool globallyEnabled,
  }) async {
    for (final profile in profiles) {
      if (!globallyEnabled || !profile.reminderEnabled) {
        await cancelBirthdayReminder(profile.id);
      } else {
        await scheduleBirthdayReminder(profile);
      }
    }
  }

  static int notificationIdFor(String profileId) =>
      profileId.hashCode & 0x7fffffff;

  int _idFor(String profileId) => notificationIdFor(profileId);
}
