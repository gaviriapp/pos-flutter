import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/permission_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';

/// Rol seleccionado por defecto en la vista de permisos.
const String mockSelectedRoleId = 'cashier';

/// Grupos de permisos que puede enviar el backend.
const List<PermissionGroupData> mockPermissionGroups = [
  PermissionGroupData(
    id: 'orders',
    name: 'Pedidos y mesas',
    permissions: [
      PermissionData(id: 'take_orders', name: 'Tomar pedidos y gestionar mesas'),
      PermissionData(id: 'modify_orders', name: 'Modificar pedidos abiertos'),
      PermissionData(id: 'cancel_orders', name: 'Cancelar pedidos abiertos'),
    ],
  ),
  PermissionGroupData(
    id: 'cash',
    name: 'Caja',
    permissions: [
      PermissionData(id: 'charge_sales', name: 'Cobrar ventas'),
      PermissionData(id: 'open_close_cash', name: 'Abrir y cerrar caja'),
      PermissionData(id: 'cash_movements', name: 'Registrar ingresos y salidas'),
    ],
  ),
  PermissionGroupData(
    id: 'catalog',
    name: 'Catálogo',
    permissions: [
      PermissionData(id: 'manage_products', name: 'Gestionar productos y categorías'),
      PermissionData(id: 'manage_combos', name: 'Gestionar combos'),
    ],
  ),
  PermissionGroupData(
    id: 'reports',
    name: 'Reportes',
    permissions: [
      PermissionData(id: 'view_sales_reports', name: 'Ver reportes de ventas'),
      PermissionData(id: 'view_cash_reports', name: 'Ver reportes de caja'),
    ],
  ),
  PermissionGroupData(
    id: 'settings',
    name: 'Configuración',
    permissions: [
      PermissionData(id: 'manage_business', name: 'Administrar datos del negocio'),
      PermissionData(id: 'manage_users', name: 'Administrar usuarios y permisos'),
    ],
  ),
  PermissionGroupData(
    id: 'invoicing',
    name: 'Facturación electrónica',
    permissions: [
      PermissionData(id: 'manage_invoicing', name: 'Configurar facturación'),
      PermissionData(id: 'view_invoices', name: 'Consultar facturas'),
    ],
  ),
];

/// Roles mock con sus permisos.
const List<RoleData> mockRoles = [
  RoleData(
    id: 'admin',
    name: 'Administrador',
    permissionIds: {
      'take_orders',
      'modify_orders',
      'cancel_orders',
      'charge_sales',
      'open_close_cash',
      'cash_movements',
      'manage_products',
      'manage_combos',
      'view_sales_reports',
      'view_cash_reports',
      'manage_business',
      'manage_users',
      'manage_invoicing',
      'view_invoices',
    },
  ),
  RoleData(
    id: 'cashier',
    name: 'Cajero',
    permissionIds: {
      'take_orders',
      'modify_orders',
      'charge_sales',
      'open_close_cash',
      'cash_movements',
      'view_invoices',
    },
  ),
  RoleData(id: 'waiter', name: 'Mesero', permissionIds: {'take_orders', 'modify_orders'}),
];

/// Usuarios mock del negocio.
const List<AppUserData> mockAppUsers = [
  AppUserData(id: 'u1', name: 'Helkin Chacon', username: 'helkin', roleId: 'admin', isActive: true),
  AppUserData(id: 'u2', name: 'Laura Gómez', username: 'laura', roleId: 'cashier', isActive: true),
  AppUserData(id: 'u3', name: 'Carlos Ruiz', username: 'carlos', roleId: 'waiter', isActive: true),
  AppUserData(id: 'u4', name: 'Ana Torres', username: 'ana', roleId: 'waiter', isActive: false),
  AppUserData(id: 'u5', name: 'Diego Pérez', username: 'diego', roleId: 'cashier', isActive: true),
];
