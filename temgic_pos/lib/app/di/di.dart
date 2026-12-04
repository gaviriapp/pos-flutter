import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:temgic_core/temgic_core.dart';

/// Application logger.
///
/// Available after [initializeDependencies] runs during startup.
Talker get appLogger => tmSl<Talker>();

/// Registers the app-wide dependencies.
///
/// API services are not bootstrapped yet. When API consumption is added, call
/// `tmRegisterCore` here and pass the base URL.
Future<void> initializeDependencies() async {
  tmRegisterLogging(enabled: kDebugMode, useHistory: false);
}
