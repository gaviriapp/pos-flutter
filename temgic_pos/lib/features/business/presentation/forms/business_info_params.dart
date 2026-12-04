import 'dart:typed_data';

/// Parámetros capturados en el formulario de datos del negocio.
class BusinessInfoParams {
  /// Crea los params.
  const new({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.city,
    this.logo,
  });

  /// Nombre comercial.
  final String name;

  /// Logo del negocio.
  final Uint8List? logo;

  /// Teléfono de contacto.
  final String phone;

  /// Correo electrónico.
  final String email;

  /// Dirección.
  final String address;

  /// Ciudad o municipio.
  final String city;
}
