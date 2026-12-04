import 'package:temgic_pos/features/tables/presentation/models/table_config_data.dart';

/// Mesas mock de la configuración de mesas.
final List<TableConfigData> mockTableConfigs = [
  for (var number = 1; number <= 30; number++)
    TableConfigData(
      id: '$number',
      name: 'Mesa ${number.toString().padLeft(2, '0')}',
      status: number == 7 || number == 19 ? TableConfigStatus.inactive : TableConfigStatus.active,
    ),
];
