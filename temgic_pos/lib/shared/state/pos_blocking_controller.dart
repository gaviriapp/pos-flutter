import 'package:flutter/foundation.dart';

/// Controla el bloqueo de una página del POS.
///
/// Cuando [blocked] es true, el contenido principal se muestra con blur y no
/// recibe interacción (ej. mientras se procesa un pago desde el ticket).
class PosBlockingController extends ChangeNotifier {
  bool _blocked = false;

  /// Si el contenido está bloqueado.
  bool get blocked => _blocked;

  /// Bloquea el contenido.
  void block() => _set(true);

  /// Desbloquea el contenido.
  void unblock() => _set(false);

  /// Alterna el estado de bloqueo.
  void toggle() => _set(!_blocked);

  void _set(bool value) {
    if (_blocked == value) {
      return;
    }
    _blocked = value;
    notifyListeners();
  }
}
