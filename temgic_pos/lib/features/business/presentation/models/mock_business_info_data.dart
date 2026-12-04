import 'package:temgic_pos/features/business/presentation/models/business_info_data.dart';

/// Ciudades disponibles para el negocio.
const List<String> mockBusinessCities = ['Bogotá, D. C.', 'Medellín', 'Cali', 'Barranquilla', 'Cartagena'];

/// Datos mock del negocio.
const BusinessInfoData mockBusinessInfo = BusinessInfoData(
  name: 'La Esquina',
  phone: '300 123 4567',
  email: 'contacto@example.com',
  address: 'Calle 10 # 15-20',
  city: 'Bogotá, D. C.',
);
