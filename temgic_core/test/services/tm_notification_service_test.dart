import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_core/temgic_core.dart';

class _RecordingNotificationService implements TmNotificationService {
  TmNotificationType? lastType;
  String? lastMessage;
  String? lastTitle;
  Duration? lastDuration;
  int dismissCount = 0;

  @override
  void show(String message, {TmNotificationType type = TmNotificationType.info, String? title, Duration? duration}) {
    lastMessage = message;
    lastType = type;
    lastTitle = title;
    lastDuration = duration;
  }

  @override
  void dismissAll() => dismissCount++;
}

void main() {
  group('TmNotificationService', () {
    test('convenience methods delegate to show with the right type', () {
      final service = _RecordingNotificationService();

      service.showError('error');
      expect(service.lastType, TmNotificationType.error);
      expect(service.lastMessage, 'error');

      service.showSuccess('success');
      expect(service.lastType, TmNotificationType.success);

      service.showWarning('warning');
      expect(service.lastType, TmNotificationType.warning);

      service.showInfo('info');
      expect(service.lastType, TmNotificationType.info);

      service.dismissAll();
      expect(service.dismissCount, 1);
    });
  });

  group('TmNoopNotificationService', () {
    test('does nothing and never throws', () {
      const service = TmNoopNotificationService();

      expect(() => service.showError('x'), returnsNormally);
      expect(() => service.show('x'), returnsNormally);
      expect(service.dismissAll, returnsNormally);
    });
  });
}
