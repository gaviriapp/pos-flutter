import '../i18n/tm_messages.dart';
import 'tm_notification_service.dart';

/// Notification service that does nothing.
///
/// Registered by `tmRegisterCore` as a safe default when the app does not
/// provide its own implementation, so `tmSl<TmNotificationService>()` never
/// throws.
class TmNoopNotificationService implements TmNotificationService {
  const TmNoopNotificationService();

  @override
  void show(String message, {TmNotificationType type = TmNotificationType.info, String? title, Duration? duration}) {}

  @override
  void dismissAll() {}
}
