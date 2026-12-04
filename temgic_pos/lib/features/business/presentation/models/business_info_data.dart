import 'dart:typed_data';

/// Datos del negocio usados por el formulario.
class BusinessInfoData {
  /// Crea los datos del negocio.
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
