import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/app/di/mock_fixtures.dart';
import 'package:temgic_pos/app/router/settings/pos_operation_page.dart';
import 'package:temgic_pos/app/router/settings/printing_page.dart';
import 'package:temgic_pos/features/access_control/presentation/pages/users_permissions_page.dart';
import 'package:temgic_pos/features/business/presentation/pages/business_info_page.dart';
import 'package:temgic_pos/features/categories/presentation/pages/categories_page.dart';
import 'package:temgic_pos/features/combos/presentation/pages/combos_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_credit_notes_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_documents_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_fiscal_configuration_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_summary_page.dart';
import 'package:temgic_pos/features/payment_methods/presentation/pages/payment_methods_page.dart';
import 'package:temgic_pos/features/products/presentation/pages/products_page.dart';
import 'package:temgic_pos/features/reports/presentation/pages/cash_closures_page.dart';
import 'package:temgic_pos/features/reports/presentation/pages/sales_report_page.dart';
import 'package:temgic_pos/features/reports/presentation/pages/top_products_page.dart';
import 'package:temgic_pos/features/settings/presentation/pages/health_option_one_page.dart';
import 'package:temgic_pos/features/settings/presentation/pages/health_option_two_page.dart';

/// Id de la sección del menú que agrupa productos, categorías y combos.
const String settingsMenuSectionId = 'menu';

/// Id de la sección Reportes del menú de configuración.
const String settingsReportsSectionId = 'reports';

/// Id de la sección Configuración del menú de configuración.
const String settingsConfigurationSectionId = 'configuration';

/// Id de la sección Sanidad del menú de configuración.
const String settingsHealthSectionId = 'health';

/// Id de la sección Facturación Electrónica del menú de configuración.
const String settingsElectronicInvoicingSectionId = 'electronicInvoicing';

/// Sección principal del menú de configuración.
class SettingsSectionConfig {
  /// Crea la sección.
  const new({required this.id, required this.title, required this.icon});

  /// Identificador único.
  final String id;

  /// Título visible.
  final String title;

  /// Icono de la sección.
  final IconData icon;
}

/// Opción (ítem) del menú de configuración.
class SettingsDestinationConfig {
  /// Crea el destino.
  const new({
    required this.id,
    required this.sectionId,
    required this.label,
    required this.routeName,
    required this.path,
    required this.builder,
  });

  /// Identificador único.
  final String id;

  /// Sección a la que pertenece.
  final String sectionId;

  /// Texto visible en el menú.
  final String label;

  /// Nombre de la ruta de GoRouter.
  final String routeName;

  /// Path de la ruta.
  final String path;

  /// Builder de la página.
  final WidgetBuilder builder;
}

/// Secciones visibles en el shell de configuración.
const List<SettingsSectionConfig> settingsSections = [
  SettingsSectionConfig(id: settingsMenuSectionId, title: 'Catálogo', icon: Icons.inventory_2_outlined),
  SettingsSectionConfig(id: settingsReportsSectionId, title: 'Reportes', icon: Icons.bar_chart_outlined),
  SettingsSectionConfig(id: settingsConfigurationSectionId, title: 'Configuración', icon: Icons.tune_outlined),
  SettingsSectionConfig(id: settingsHealthSectionId, title: 'Sanidad', icon: Icons.health_and_safety_outlined),
  SettingsSectionConfig(
    id: settingsElectronicInvoicingSectionId,
    title: 'Facturación Electrónica',
    icon: Icons.request_quote_outlined,
  ),
];

/// Destinos del shell de configuración.
///
/// El orden de esta lista es el orden de los branches del
/// `StatefulShellRoute` y también el orden de los ítems dentro de cada sección.
final List<SettingsDestinationConfig> settingsDestinations = [
  SettingsDestinationConfig(
    id: CategoriesPage.routeName,
    sectionId: settingsMenuSectionId,
    label: 'Categorías',
    routeName: CategoriesPage.routeName,
    path: '/settings/categories',
    builder: (_) => const CategoriesPage(categories: categoryFixtures, products: productFixtures),
  ),
  SettingsDestinationConfig(
    id: ProductsPage.routeName,
    sectionId: settingsMenuSectionId,
    label: 'Productos',
    routeName: ProductsPage.routeName,
    path: '/settings/products',
    builder: (_) => const ProductsPage(products: productFixtures, categories: categoryFixtures),
  ),
  SettingsDestinationConfig(
    id: CombosPage.routeName,
    sectionId: settingsMenuSectionId,
    label: 'Combos',
    routeName: CombosPage.routeName,
    path: '/settings/combos',
    builder: (_) => const CombosPage(combos: comboFixtures, products: productFixtures, categories: categoryFixtures),
  ),
  SettingsDestinationConfig(
    id: SalesReportPage.routeName,
    sectionId: settingsReportsSectionId,
    label: 'Ventas',
    routeName: SalesReportPage.routeName,
    path: '/settings/reports/sales',
    builder: (_) => const SalesReportPage(),
  ),
  SettingsDestinationConfig(
    id: CashClosuresPage.routeName,
    sectionId: settingsReportsSectionId,
    label: 'Cierres de caja',
    routeName: CashClosuresPage.routeName,
    path: '/settings/reports/cash-closures',
    builder: (_) => const CashClosuresPage(),
  ),
  SettingsDestinationConfig(
    id: TopProductsPage.routeName,
    sectionId: settingsReportsSectionId,
    label: 'Productos más vendidos',
    routeName: TopProductsPage.routeName,
    path: '/settings/reports/top-products',
    builder: (_) => const TopProductsPage(),
  ),
  SettingsDestinationConfig(
    id: BusinessInfoPage.routeName,
    sectionId: settingsConfigurationSectionId,
    label: 'Datos del negocio',
    routeName: BusinessInfoPage.routeName,
    path: '/settings/config/business',
    builder: (_) => const BusinessInfoPage(),
  ),
  SettingsDestinationConfig(
    id: PosOperationPage.routeName,
    sectionId: settingsConfigurationSectionId,
    label: 'Operación del POS',
    routeName: PosOperationPage.routeName,
    path: '/settings/config/pos-operation',
    builder: (_) => const PosOperationPage(),
  ),
  SettingsDestinationConfig(
    id: PaymentMethodsPage.routeName,
    sectionId: settingsConfigurationSectionId,
    label: 'Métodos de pago',
    routeName: PaymentMethodsPage.routeName,
    path: '/settings/config/payment-methods',
    builder: (_) => const PaymentMethodsPage(),
  ),
  SettingsDestinationConfig(
    id: UsersPermissionsPage.routeName,
    sectionId: settingsConfigurationSectionId,
    label: 'Usuarios y permisos',
    routeName: UsersPermissionsPage.routeName,
    path: '/settings/config/users-permissions',
    builder: (_) => const UsersPermissionsPage(),
  ),
  SettingsDestinationConfig(
    id: PrintingPage.routeName,
    sectionId: settingsConfigurationSectionId,
    label: 'Impresión',
    routeName: PrintingPage.routeName,
    path: '/settings/config/printing',
    builder: (_) => const PrintingPage(),
  ),
  SettingsDestinationConfig(
    id: HealthOptionOnePage.routeName,
    sectionId: settingsHealthSectionId,
    label: 'Sanidad 1',
    routeName: HealthOptionOnePage.routeName,
    path: '/settings/health/1',
    builder: (_) => const HealthOptionOnePage(),
  ),
  SettingsDestinationConfig(
    id: HealthOptionTwoPage.routeName,
    sectionId: settingsHealthSectionId,
    label: 'Sanidad 2',
    routeName: HealthOptionTwoPage.routeName,
    path: '/settings/health/2',
    builder: (_) => const HealthOptionTwoPage(),
  ),
  SettingsDestinationConfig(
    id: ElectronicInvoicingSummaryPage.routeName,
    sectionId: settingsElectronicInvoicingSectionId,
    label: 'Resumen',
    routeName: ElectronicInvoicingSummaryPage.routeName,
    path: '/settings/electronic-invoicing/summary',
    builder: (_) => const ElectronicInvoicingSummaryPage(),
  ),
  SettingsDestinationConfig(
    id: ElectronicInvoicingDocumentsPage.routeName,
    sectionId: settingsElectronicInvoicingSectionId,
    label: 'Documentos',
    routeName: ElectronicInvoicingDocumentsPage.routeName,
    path: '/settings/electronic-invoicing/documents',
    builder: (_) => const ElectronicInvoicingDocumentsPage(),
  ),
  SettingsDestinationConfig(
    id: ElectronicInvoicingCreditNotesPage.routeName,
    sectionId: settingsElectronicInvoicingSectionId,
    label: 'Notas crédito',
    routeName: ElectronicInvoicingCreditNotesPage.routeName,
    path: '/settings/electronic-invoicing/credit-notes',
    builder: (_) => const ElectronicInvoicingCreditNotesPage(),
  ),
  SettingsDestinationConfig(
    id: ElectronicInvoicingFiscalConfigurationPage.routeName,
    sectionId: settingsElectronicInvoicingSectionId,
    label: 'Configuración fiscal',
    routeName: ElectronicInvoicingFiscalConfigurationPage.routeName,
    path: '/settings/electronic-invoicing/fiscal-configuration',
    builder: (_) => const ElectronicInvoicingFiscalConfigurationPage(),
  ),
];

/// Destino que se abre al entrar a configuración.
SettingsDestinationConfig get settingsEntryDestination =>
    settingsDestinations.firstWhere((destination) => destination.id == ProductsPage.routeName);

/// Sección que contiene un ítem.
SettingsSectionConfig settingsSectionForItem(String itemId) {
  final destination = settingsDestinations.firstWhere((destination) => destination.id == itemId);
  return settingsSections.firstWhere((section) => section.id == destination.sectionId);
}

/// Genera los branches del `StatefulShellRoute` de configuración.
List<StatefulShellBranch> buildSettingsShellBranches() => [
  for (final destination in settingsDestinations)
    StatefulShellBranch(
      routes: [
        GoRoute(
          name: destination.routeName,
          path: destination.path,
          builder: (context, _) => destination.builder(context),
        ),
      ],
    ),
];
