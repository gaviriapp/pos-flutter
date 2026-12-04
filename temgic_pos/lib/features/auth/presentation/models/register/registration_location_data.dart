/// Municipio usado en el paso 2 del registro.
class RegistrationMunicipality {
  /// Crea el municipio.
  const new({required this.id, required this.name});

  /// Identificador único.
  final int id;

  /// Nombre visible.
  final String name;
}

/// Departamento usado en el paso 2 del registro.
class RegistrationDepartment {
  /// Crea el departamento.
  const new({required this.id, required this.name, required this.municipalities});

  /// Identificador único.
  final int id;

  /// Nombre visible.
  final String name;

  /// Municipios del departamento.
  final List<RegistrationMunicipality> municipalities;
}
