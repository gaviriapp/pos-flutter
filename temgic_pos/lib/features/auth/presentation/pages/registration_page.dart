import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/forms.dart';
import 'package:temgic_pos/features/auth/presentation/models/register/mock_registration_locations.dart';
import 'package:temgic_pos/features/auth/presentation/pages/login_page.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_admin_step.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_business_step.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_establishment_step.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_header.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_card.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_frame.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_illustration.dart';
import 'package:temgic_pos/features/tables/presentation/pages/tables_page.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración inicial del negocio.
class RegistrationPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'register';

  /// Creates the [RegistrationPage].
  const new({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  static const int _maxLogoSize = 2 * 1024 * 1024;

  late final FormGroup _businessForm;
  late final FormGroup _establishmentForm;
  late final FormGroup _adminForm;
  StreamSubscription<dynamic>? _departmentSubscription;
  TmFileItem? _logoFile;
  String? _logoError;
  bool _pickingLogo = false;
  int _currentStep = 1;

  @override
  void initState() {
    super.initState();
    _businessForm = RegistrationBusinessFormController.build();
    _establishmentForm = RegistrationEstablishmentFormController.build();
    _adminForm = RegistrationAdminFormController.build();
    _departmentSubscription = _establishmentForm
        .control(RegistrationEstablishmentFormController.departmentControl)
        .valueChanges
        .listen((_) => _syncMunicipality());
  }

  @override
  void dispose() {
    unawaited(_departmentSubscription?.cancel());
    _businessForm.dispose();
    _establishmentForm.dispose();
    _adminForm.dispose();
    super.dispose();
  }

  Future<void> _pickLogo() async {
    if (_pickingLogo) {
      return;
    }
    setState(() => _pickingLogo = true);

    try {
      final files = await TmFilePickerService.pickFiles(allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp']);
      if (!mounted || files.isEmpty) {
        return;
      }

      final file = files.first;
      if (file.size > _maxLogoSize) {
        setState(() => _logoError = 'El logo debe pesar máximo 2 MB.');
        return;
      }
      if (file.bytes == null) {
        setState(() => _logoError = 'No se pudo leer el archivo. Intenta de nuevo.');
        return;
      }

      setState(() {
        _logoFile = file;
        _logoError = null;
      });
    } finally {
      if (mounted) {
        setState(() => _pickingLogo = false);
      }
    }
  }

  void _removeLogo() {
    setState(() {
      _logoFile = null;
      _logoError = null;
    });
  }

  void _syncMunicipality() {
    final departmentId =
        _establishmentForm.control(RegistrationEstablishmentFormController.departmentControl).value as int?;
    final municipalityId =
        _establishmentForm.control(RegistrationEstablishmentFormController.municipalityControl).value as int?;
    final department = findRegistrationDepartment(departmentId);
    final belongsToDepartment =
        department != null && department.municipalities.any((municipality) => municipality.id == municipalityId);

    if (municipalityId != null && !belongsToDepartment) {
      _establishmentForm.control(RegistrationEstablishmentFormController.municipalityControl).value = null;
    }
  }

  void _continueBusiness() {
    _businessForm.markAllAsTouched();
    if (_businessForm.invalid) {
      return;
    }

    final params = RegistrationBusinessFormMapper.fromForm(_businessForm, logo: _logoFile?.bytes);
    if (params == null) {
      return;
    }

    setState(() => _currentStep = 2);
  }

  void _continueEstablishment() {
    _establishmentForm.markAllAsTouched();
    if (_establishmentForm.invalid) {
      return;
    }

    final params = RegistrationEstablishmentFormMapper.fromForm(_establishmentForm);
    if (params == null) {
      return;
    }

    setState(() => _currentStep = 3);
  }

  void _finalizeAdmin() {
    _adminForm.markAllAsTouched();
    if (_adminForm.invalid) {
      return;
    }

    final params = RegistrationAdminFormMapper.fromForm(_adminForm);
    if (params == null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro completado.')));
    context.goNamed(TablesPage.routeName);
  }

  void _goToLogin() {
    context.goNamed(LoginPage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return AuthFrame(
      child: Stack(
        fit: StackFit.expand,
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(TmSpacing.xl, TmSpacing.lg, TmSpacing.xl, TmSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RegistrationHeader(currentStep: _currentStep),
                const SizedBox(height: TmSpacing.lg),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: AuthCard(
                      leftFlex: 7,
                      rightFlex: 17,
                      illustration: const AuthIllustration(
                        assetPath: 'assets/images/registration_storefront.webp',
                        imageWidth: 260,
                      ),
                      child: _currentStep == 1
                          ? RegistrationBusinessStep(
                              form: _businessForm,
                              logoFile: _logoFile,
                              pickingLogo: _pickingLogo,
                              logoError: _logoError,
                              onPickLogo: _pickLogo,
                              onRemoveLogo: _removeLogo,
                              onContinue: _continueBusiness,
                            )
                          : _currentStep == 2
                          ? RegistrationEstablishmentStep(form: _establishmentForm, onContinue: _continueEstablishment)
                          : RegistrationAdminStep(form: _adminForm, onFinalize: _finalizeAdmin),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: TmSpacing.lg,
            right: TmSpacing.xl,
            child: TmIconButton(icon: Icons.close, tooltip: 'Volver al inicio de sesión', onPressed: _goToLogin),
          ),
        ],
      ),
    );
  }
}
