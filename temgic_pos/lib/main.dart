import 'package:flutter/material.dart';
import 'package:temgic_pos/app/app.dart';
import 'package:temgic_pos/app/di/di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const TemgicPosApp());
}
