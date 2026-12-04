import '../i18n/tm_messages.dart';

/// Contract for user-facing notifications (toasts, banners, snackbars, ...).
///
/// Core only defines this contract (plus a no-op fallback); each app registers
/// its own implementation (toast library, SnackBar, custom overlay, ...).
/// Implementations only need to override [show] and [dismissAll]; the
/// convenience shortcuts live in [TmNotificationServiceExtensions].
///
/// Note (Flutter web): avoid tearing down an `AnimatedList` from a timer that
/// races the exit animation of its last item. It triggers a known framework
/// double-dispose on web (flutter/flutter#192533). Drive the teardown from the
/// animation completion instead.
abstract class TmNotificationService {
  /// Shows a notification of the given [type].
  ///
  /// [title] defaults to the localized title resolved through
  /// `TmMessages.notifications` by the implementation.
  void show(String message, {TmNotificationType type = TmNotificationType.info, String? title, Duration? duration});

  /// Dismisses all currently visible notifications.
  void dismissAll();
}

/// Convenience shortcuts for [TmNotificationService].
extension TmNotificationServiceExtensions on TmNotificationService {
  void showError(String message, {String? title, Duration duration = const Duration(seconds: 4)}) {
    show(message, type: TmNotificationType.error, title: title, duration: duration);
  }

  void showSuccess(String message, {String? title, Duration duration = const Duration(seconds: 3)}) {
    show(message, type: TmNotificationType.success, title: title, duration: duration);
  }

  void showWarning(String message, {String? title, Duration duration = const Duration(seconds: 3)}) {
    show(message, type: TmNotificationType.warning, title: title, duration: duration);
  }

  void showInfo(String message, {String? title, Duration duration = const Duration(seconds: 3)}) {
    show(message, type: TmNotificationType.info, title: title, duration: duration);
  }
}
