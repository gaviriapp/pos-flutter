import 'package:temgic_pos/features/auth/presentation/models/register/registration_location_data.dart';

/// Departamentos y municipios mock del paso 2 del registro.
const List<RegistrationDepartment> registrationDepartments = [
  RegistrationDepartment(
    id: 1,
    name: 'Antioquia',
    municipalities: [
      RegistrationMunicipality(id: 1, name: 'Medellín'),
      RegistrationMunicipality(id: 2, name: 'Bello'),
      RegistrationMunicipality(id: 3, name: 'Envigado'),
      RegistrationMunicipality(id: 4, name: 'Rionegro'),
    ],
  ),
  RegistrationDepartment(
    id: 2,
    name: 'Cundinamarca',
    municipalities: [
      RegistrationMunicipality(id: 5, name: 'Bogotá D.C.'),
      RegistrationMunicipality(id: 6, name: 'Soacha'),
      RegistrationMunicipality(id: 7, name: 'Chía'),
      RegistrationMunicipality(id: 8, name: 'Zipaquirá'),
    ],
  ),
  RegistrationDepartment(
    id: 3,
    name: 'Valle del Cauca',
    municipalities: [
      RegistrationMunicipality(id: 9, name: 'Cali'),
      RegistrationMunicipality(id: 10, name: 'Palmira'),
      RegistrationMunicipality(id: 11, name: 'Buenaventura'),
    ],
  ),
  RegistrationDepartment(
    id: 4,
    name: 'Atlántico',
    municipalities: [
      RegistrationMunicipality(id: 12, name: 'Barranquilla'),
      RegistrationMunicipality(id: 13, name: 'Soledad'),
    ],
  ),
  RegistrationDepartment(
    id: 5,
    name: 'Santander',
    municipalities: [
      RegistrationMunicipality(id: 14, name: 'Bucaramanga'),
      RegistrationMunicipality(id: 15, name: 'Floridablanca'),
    ],
  ),
  RegistrationDepartment(
    id: 6,
    name: 'Bolívar',
    municipalities: [RegistrationMunicipality(id: 16, name: 'Cartagena')],
  ),
  RegistrationDepartment(
    id: 7,
    name: 'Risaralda',
    municipalities: [
      RegistrationMunicipality(id: 17, name: 'Pereira'),
      RegistrationMunicipality(id: 18, name: 'Dosquebradas'),
    ],
  ),
];

/// Busca un departamento por su id.
RegistrationDepartment? findRegistrationDepartment(int? id) {
  if (id == null) {
    return null;
  }
  for (final department in registrationDepartments) {
    if (department.id == id) {
      return department;
    }
  }
  return null;
}

/// Busca un municipio dentro de un departamento.
RegistrationMunicipality? findRegistrationMunicipality(RegistrationDepartment? department, int? id) {
  if (department == null || id == null) {
    return null;
  }
  for (final municipality in department.municipalities) {
    if (municipality.id == id) {
      return municipality;
    }
  }
  return null;
}
