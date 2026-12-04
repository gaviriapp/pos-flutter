/// TEMGIC Core - infraestructura y lógica transversal para las apps Temgic.
///
/// Import only this file:
/// ```dart
/// import 'package:temgic_core/temgic_core.dart';
/// ```
library;

// Data
export 'src/data/tm_repository_utils.dart';

// DI
export 'src/di/tm_di.dart';

// Errors
export 'src/errors/tm_exceptions.dart';
export 'src/errors/tm_failures.dart';

// Forms
export 'src/forms/tm_decimal_value_accessor.dart';

// i18n
export 'src/i18n/tm_messages.dart';

// Result
export 'src/result/tm_result.dart';

// Services
export 'src/services/tm_analytics_service.dart';
export 'src/services/tm_api_client.dart';
export 'src/services/tm_local_auth_service.dart';
export 'src/services/tm_network_service.dart';
export 'src/services/tm_noop_notification_service.dart';
export 'src/services/tm_notification_service.dart';
export 'src/services/tm_secure_storage_service.dart';
export 'src/services/tm_shared_prefs_service.dart';

// Use cases
export 'src/usecases/tm_usecase.dart';

// Utils
export 'src/utils/extensions/tm_int_extensions.dart';
export 'src/utils/extensions/tm_num_extensions.dart';
export 'src/utils/extensions/tm_string_extensions.dart';
