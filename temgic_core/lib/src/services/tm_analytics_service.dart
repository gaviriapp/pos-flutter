/// Provider-agnostic analytics contract.
///
/// The UI depends on this interface, not on a concrete provider. Register an
/// implementation (Firebase, Google Analytics, etc.) from the app.
abstract class TmAnalyticsService {
  /// Logs a custom event.
  Future<void> logEvent({required String eventName, Map<String, Object?>? parameters});

  /// Logs a screen view.
  Future<void> logScreenView({required String screenName, String? screenClass});

  /// Sets a user property.
  Future<void> setUserProperty({required String name, required String? value});

  /// Sets (or clears) the user id.
  Future<void> setUserId(String? userId);

  /// Resets analytics data, typically on logout.
  Future<void> resetAnalyticsData();
}
