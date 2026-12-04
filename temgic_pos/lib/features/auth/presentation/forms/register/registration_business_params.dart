import 'dart:typed_data';

/// Parámetros del paso 1 del registro.
class RegistrationBusinessParams {
  /// Crea los parámetros.
  const new({
    required this.commercialName,
    required this.legalName,
    required this.taxId,
    required this.email,
    this.logo,
  });

  /// Nombre comercial del negocio.
  final String commercialName;

  /// Razón social.
  final String legalName;

  /// NIT o identificación fiscal.
  final String taxId;

  /// Correo electrónico.
  final String email;

  /// Logo del negocio en bytes, si fue seleccionado.
  final Uint8List? logo;
}
