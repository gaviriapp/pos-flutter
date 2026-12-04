import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/login/forms.dart';
import 'package:temgic_pos/features/auth/presentation/pages/registration_page.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/login/login_form_panel.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_card.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_frame.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_illustration.dart';
import 'package:temgic_pos/features/tables/presentation/pages/tables_page.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de inicio de sesión.
class LoginPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'login';

  /// Creates the [LoginPage].
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = LoginFormController.build();
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = LoginFormMapper.fromForm(_form);
    if (params == null) {
      return;
    }

    context.goNamed(TablesPage.routeName);
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    return AuthFrame(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(TmSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: AuthCard(
              illustration: const AuthIllustration(),
              child: LoginFormPanel(
                form: _form,
                onSubmit: _submit,
                onForgotPassword: () => _showPendingAction('Recuperar contraseña'),
                onRegister: () => context.pushNamed(RegistrationPage.routeName),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
