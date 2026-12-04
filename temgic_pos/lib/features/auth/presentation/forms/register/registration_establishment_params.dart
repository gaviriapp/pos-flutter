import 'package:temgic_pos/features/auth/presentation/models/register/registration_operation_modality.dart';

/// Parámetros del paso 2 del registro.
class RegistrationEstablishmentParams {
  /// Crea los parámetros.
  const new({
    required this.name,
    required this.department,
    required this.municipality,
    required this.address,
    required this.phone,
    required this.operationModality,
    required this.tableManagement,
    required this.inventoryManagement,
  });

  /// Nombre del establecimiento.
  final String name;

  /// Departamento seleccionado.
  final String? department;

  /// Municipio seleccionado.
  final String? municipality;

  /// Dirección.
  final String address;

  /// Teléfono.
  final String phone;

  /// Modalidad de operación.
  final RegistrationOperationModality operationModality;

  /// Si el establecimiento maneja mesas.
  final bool tableManagement;

  /// Si el establecimiento maneja inventario.
  final bool inventoryManagement;
}
