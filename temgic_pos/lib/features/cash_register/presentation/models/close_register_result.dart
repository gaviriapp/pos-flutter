/// Resultado de confirmar el cierre de caja.
class CloseRegisterResult {
  /// Crea el [CloseRegisterResult].
  const new({required this.countedCash, required this.observation});

  /// Efectivo contado físicamente.
  final int countedCash;

  /// Observación opcional escrita por el cajero.
  final String observation;
}
