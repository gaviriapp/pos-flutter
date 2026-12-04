import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/forms.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/user_password_dialog.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para crear o editar un usuario.
class UserFormDialog extends StatefulWidget {
  /// Crea el modal.
  const new({
    required this.roles,
    this.user,
    this.initialRoleId,
    this.passwordUpdated = false,
    this.onPasswordSaved,
    super.key,
  });

  /// Roles disponibles.
  final List<RoleData> roles;

  /// Usuario a editar. Si es null, se crea uno nuevo.
  final AppUserData? user;

  /// Rol inicial al crear.
  final String? initialRoleId;

  /// Si la contraseña ya fue actualizada en esta sesión.
  final bool passwordUpdated;

  /// Callback cuando se guarda una nueva contraseña.
  final ValueChanged<UserPasswordParams>? onPasswordSaved;

  /// Abre el modal y devuelve los params guardados.
  static Future<UserParams?> show(
    BuildContext context, {
    required List<RoleData> roles,
    AppUserData? user,
    String? initialRoleId,
    bool passwordUpdated = false,
    ValueChanged<UserPasswordParams>? onPasswordSaved,
  }) {
    return TmDialog.showContent<UserParams>(
      context,
      maxWidth: 620,
      barrierDismissible: false,
      content: UserFormDialog(
        roles: roles,
        user: user,
        initialRoleId: initialRoleId,
        passwordUpdated: passwordUpdated,
        onPasswordSaved: onPasswordSaved,
      ),
    );
  }

  @override
  State<UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends State<UserFormDialog> {
  late final FormGroup _form;

  bool get _isEditing => widget.user != null;

  List<TmSelectItem> get _roleItems => [
    for (var index = 0; index < widget.roles.length; index++)
      TmSelectItem(id: index + 1, name: widget.roles[index].name),
  ];

  @override
  void initState() {
    super.initState();
    _form = UserFormController.build(roles: widget.roles, user: widget.user, initialRoleId: widget.initialRoleId);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _close() {
    Navigator.of(context, rootNavigator: true).pop();
  }

  Future<bool> _openPasswordDialog() async {
    final user = widget.user;
    if (user == null) {
      return false;
    }

    final params = await UserPasswordDialog.show(context, userName: user.name);
    if (!mounted || params == null) {
      return false;
    }

    widget.onPasswordSaved?.call(params);
    return true;
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = UserFormMapper.fromForm(_form, roles: widget.roles);
    if (params == null) {
      return;
    }

    Navigator.of(context, rootNavigator: true).pop(params);
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return SizedBox(
      width: double.infinity,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
        child: ColoredBox(
          color: colors.background,
          child: ReactiveForm(
            formGroup: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                  child: _UserDialogHeader(isEditing: _isEditing, onClose: _close),
                ),
                Divider(height: 1, color: colors.divider),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TmInput<String>(
                          formControlName: UserFormController.nameControl,
                          labelText: 'Nombre completo *',
                          hintText: 'Ej. Sofía Martínez',
                          validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre completo.'},
                        ),
                        const SizedBox(height: TmSpacing.md),
                        TmInput<String>(
                          formControlName: UserFormController.usernameControl,
                          labelText: 'Usuario *',
                          hintText: 'Ej. sofia',
                          helperText: 'Se usará para iniciar sesión.',
                          validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre de usuario.'},
                        ),
                        const SizedBox(height: TmSpacing.md),
                        if (!_isEditing) ...[
                          TmPasswordInput(
                            formControlName: UserFormController.passwordControl,
                            labelText: 'Contraseña *',
                            hintText: 'Ingresa la contraseña',
                            validationMessages: {ValidationMessage.required: (_) => 'Ingresa una contraseña.'},
                          ),
                          const SizedBox(height: TmSpacing.md),
                        ],
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TmDropdown(
                                formControlName: UserFormController.roleControl,
                                labelText: 'Rol',
                                hint: 'Selecciona un rol',
                                items: _roleItems,
                                helperText: 'El rol define los permisos de este usuario.',
                                validationMessages: {ValidationMessage.required: (_) => 'Selecciona un rol.'},
                              ),
                            ),
                            const SizedBox(width: TmSpacing.md),
                            const Expanded(child: _ActiveUserField()),
                          ],
                        ),
                        if (_isEditing) ...[
                          const SizedBox(height: TmSpacing.lg),
                          Divider(height: 1, color: colors.divider),
                          const SizedBox(height: TmSpacing.lg),
                          _PasswordSection(
                            initialUpdated: widget.passwordUpdated,
                            onChangePassword: _openPasswordDialog,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
                  child: ReactiveFormConsumer(
                    builder: (context, form, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: TmButton(label: 'Cancelar', variant: TmButtonVariant.outlined, onPressed: _close),
                          ),
                          const SizedBox(width: TmSpacing.md),
                          Expanded(
                            child: TmButton(
                              label: _isEditing ? 'Guardar cambios' : 'Crear usuario',
                              onPressed: form.valid ? _save : null,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UserDialogHeader extends StatelessWidget {
  const new({required this.isEditing, required this.onClose});

  final bool isEditing;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: TmSizes.controlLg,
          height: TmSizes.controlLg,
          decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.lg)),
          child: Icon(
            isEditing ? Icons.edit_outlined : Icons.person_add_alt_1_outlined,
            size: TmSizes.iconLg,
            color: colors.primary,
          ),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEditing ? 'Editar usuario' : 'Nuevo usuario',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                isEditing
                    ? 'Actualiza los datos de acceso del empleado.'
                    : 'Crea un acceso para un empleado de tu negocio.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: onClose),
      ],
    );
  }
}

class _ActiveUserField extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Estado', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
        const SizedBox(height: 6),
        ReactiveFormConsumer(
          builder: (context, form, child) {
            final active = form.control(UserFormController.activeControl).value as bool? ?? false;
            return TmSwitch(formControlName: UserFormController.activeControl, label: active ? 'Activo' : 'Inactivo');
          },
        ),
      ],
    );
  }
}

class _PasswordSection extends StatefulWidget {
  const new({required this.initialUpdated, required this.onChangePassword});

  final bool initialUpdated;
  final Future<bool> Function() onChangePassword;

  @override
  State<_PasswordSection> createState() => _PasswordSectionState();
}

class _PasswordSectionState extends State<_PasswordSection> {
  late bool _updated;

  @override
  void initState() {
    super.initState();
    _updated = widget.initialUpdated;
  }

  Future<void> _changePassword() async {
    final updated = await widget.onChangePassword();
    if (!mounted || !updated) {
      return;
    }
    setState(() => _updated = true);
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Contraseña', style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
              if (_updated) ...[
                const SizedBox(height: TmSpacing.xxs),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: TmSizes.iconSm, color: colors.success),
                    const SizedBox(width: TmSpacing.xs),
                    Text('Contraseña actualizada', style: tm.textTheme.bodySM.copyWith(color: colors.success)),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        TmButton(label: 'Cambiar contraseña', variant: TmButtonVariant.outlined, onPressed: _changePassword),
      ],
    );
  }
}
