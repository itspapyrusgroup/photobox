import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:go_transitions/go_transitions.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/route_error_page.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/choose_branch_page/choose_branch_page.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/configurations_page.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/environment_configurations_page/environment_configurations_page.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/customer_home_page.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/booth_configuration_page/booth_configuration_page.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/service_type_configuration_page/service_type_configuration_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/edit_studio_page/edit_studio_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/choose_background_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/choose_filter_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/choose_layout_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_photos_page/choose_photos_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/choose_stickers_page.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/review_page.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/choose_product_page.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/order_package_status_page.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/choose_print_addons_page.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/print_addon_application_page.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/photos_capture_page.dart';
import 'package:papyrusphotobox/features/printing/view/pages/printing_instruction_page/printing_instruction_page.dart';
import 'package:papyrusphotobox/features/printing/view/pages/printing_out_page/printing_out_page.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/system_status_page.dart';
import 'package:papyrusphotobox/features/thank_customer/view/pages/thank_customer_page/thank_customer_page.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/pages/pre_editing_qr_code_scan_page/pre_editing_qr_code_scan_page.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/pages/pre_photos_capture_qr_code_scan_page/pre_photos_capture_qr_code_scan_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'routes.g.dart';

final _isDesktopFlow = isDesktopFlowPlatform;
final _isMobile = isCustomerPlatform;

@riverpod
GoRouter goRouter(Ref ref) {
  final isAuthenticated =
      ref.watch(branchNotifierProvider.select((v) => v != null));
  final isBoothConfigurationReady = ref.watch(
      deviceConfigurationsNotifierProvider.select((v) => v.boothName != null));
  final isServiceTypeReady = ref.watch(deviceConfigurationsNotifierProvider
      .select((v) => v.serviceType != null));
  final isEnvironmentReady =
      ref.watch(configurationsNotifierProvider.select((v) => [
            // All the mandatory fields must not be empty
            v.environment.bffApiUrl,
            v.environment.cameraApiUrl,
            v.environment.photosPath
          ].every((e) => e.isNotEmpty)));

  final directOrder = ref.watch(deviceConfigurationsNotifierProvider
      .select((v) => v.serviceType?.directOrder));

  return GoRouter(
    observers: [GoTransition.observer],
    initialLocation: AppPaths.customerHome.path,
    errorBuilder: (_, state) => RouteErrorPage(state: state),
    redirect: (context, state) {
      final currentPath = state.uri.path;

      if (!isEnvironmentReady) return AppPaths.environmentConfiguration.path;
      if (!isAuthenticated) return AppPaths.chooseBranch.path;

      if (_isDesktopFlow) {
        if (!isBoothConfigurationReady) {
          return AppPaths.boothConfiguration.path;
        } else if (!isServiceTypeReady) {
          return AppPaths.serviceTypeConfiguration.path;
        }

        // Redirect to prePhotosCaptureQrCodeScan when trying to navigate to customerHome
        // because prePhotosCaptureQrCodeScan is the home page when directOrder is false.
        final isNavigatingToHome = currentPath.replaceAll("/", "") ==
            AppPaths.customerHome.path.replaceAll("/", "");
        if (directOrder == false && isNavigatingToHome) {
          return '${AppPaths.customerHome.path}${AppPaths.prePhotosCaptureQrCodeScan.path}';
        }
      }

      if (_isMobile) {
        // Prevent mobile device from accessing prePhotosCaptureQrCodeScan route
        if (currentPath.contains(AppPaths.prePhotosCaptureQrCodeScan.path)) {
          return AppPaths.customerHome.path;
        }
      }

      // Simulates error
      // final name = '/${state.uri.pathSegments.last}';
      // if (name == AppPaths.choosePhotos.path) {
      //   return '/this-route-does-not-exist';
      // }

      return null;
    },
    routes: [
      GoRoute(
        path: AppPaths.environmentConfiguration.goRoute,
        name: AppPaths.environmentConfiguration.path,
        builder: (_, __) => const EnvironmentConfigurationPage(),
      ),
      GoRoute(
        path: AppPaths.chooseBranch.goRoute,
        name: AppPaths.chooseBranch.path,
        builder: (_, __) => const ChooseBranchPage(),
      ),
      GoRoute(
        path: AppPaths.boothConfiguration.goRoute,
        name: AppPaths.boothConfiguration.path,
        builder: (_, __) => const BoothConfigurationPage(),
      ),
      GoRoute(
        path: AppPaths.serviceTypeConfiguration.goRoute,
        name: AppPaths.serviceTypeConfiguration.path,
        builder: (_, __) => const ServiceTypeConfigurationPage(),
      ),
      GoRoute(
        path: AppPaths.configurations.goRoute,
        name: AppPaths.configurations.path,
        builder: (_, __) => const ConfigurationsPage(),
      ),
      GoRoute(
        path: AppPaths.systemStatus.goRoute,
        name: AppPaths.systemStatus.path,
        builder: (_, __) => const SystemStatusPage(),
      ),
      GoRoute(
        path: AppPaths.customerHome.goRoute,
        name: AppPaths.customerHome.path,
        builder: (_, __) => const CustomerHomePage(),
        routes: [
          GoRoute(
            path: AppPaths.chooseProduct.goRoute.substring(1),
            name: AppPaths.chooseProduct.path,
            builder: (_, __) => const ChooseProductPage(),
            pageBuilder: GoTransitions.slide.toTop.call,
            routes: [
              GoRoute(
                path: AppPaths.orderPackageStatus.goRoute.substring(1),
                name: AppPaths.orderPackageStatus.path,
                builder: (_, state) {
                  final statusString =
                      (state.uri.queryParameters['status'] ?? '').toLowerCase();
                  final status = OrderPackageStatusPageStatus.values
                          .firstWhereOrNull(
                              (e) => e.name.toLowerCase() == statusString) ??
                      OrderPackageStatusPageStatus.pending;
                  final isOffline =
                      state.uri.queryParameters['isOffline']?.toLowerCase() ==
                          'true';
                  return OrderPackageStatusPage(
                    status: status,
                    isOffline: isOffline,
                    transactionCode:
                        state.uri.queryParameters['transactionCode'],
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: AppPaths.prePhotosCaptureQrCodeScan.goRoute.substring(1),
            name: AppPaths.prePhotosCaptureQrCodeScan.path,
            builder: (_, state) {
              final transactionCode =
                  state.uri.queryParameters['transactionCode'];
              return PrePhotosCaptureQrCodeScanPage(
                transactionCode: transactionCode,
              );
            },
            routes: [
              GoRoute(
                path: AppPaths.photosCapture.goRoute.substring(1),
                name: AppPaths.photosCapture.path,
                builder: (_, __) => const PhotosCapturePage(),
              ),
            ],
          ),
          GoRoute(
            path: AppPaths.preEditingQrCodeScan.goRoute.substring(1),
            name: AppPaths.preEditingQrCodeScan.path,
            builder: (_, __) => const PreEditingQrCodeScanPage(),
            routes: [
              GoRoute(
                path: AppPaths.choosePhotos.goRoute.substring(1),
                name: AppPaths.choosePhotos.path,
                builder: (_, __) => const ChoosePhotosPage(),
                routes: [
                  GoRoute(
                    path: AppPaths.editStudio.goRoute.substring(1),
                    name: AppPaths.editStudio.path,
                    builder: (_, __) => const EditStudioPage(),
                  ),
                  GoRoute(
                    path: AppPaths.chooseFilter.goRoute.substring(1),
                    name: AppPaths.chooseFilter.path,
                    builder: (_, __) => const ChooseFilterPage(),
                  ),
                  GoRoute(
                    path: AppPaths.chooseLayout.goRoute.substring(1),
                    name: AppPaths.chooseLayout.path,
                    builder: (_, __) => const ChooseLayoutPage(),
                  ),
                  GoRoute(
                    path: AppPaths.chooseBackground.goRoute.substring(1),
                    name: AppPaths.chooseBackground.path,
                    builder: (_, __) => const ChooseBackgroundPage(),
                  ),
                  GoRoute(
                    path: AppPaths.chooseStickers.goRoute.substring(1),
                    name: AppPaths.chooseStickers.path,
                    builder: (_, __) => const ChooseStickersPage(),
                  ),
                  GoRoute(
                    path: AppPaths.review.goRoute.substring(1),
                    name: AppPaths.review.path,
                    builder: (_, __) => const ReviewPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppPaths.choosePrintAddons.goRoute,
        name: AppPaths.choosePrintAddons.path,
        builder: (_, __) => const ChoosePrintAddonsPage(),
        pageBuilder: GoTransitions.slide.toTop.call,
      ),
      GoRoute(
        path: AppPaths.printAddonApplication.goRoute,
        name: AppPaths.printAddonApplication.path,
        builder: (_, __) => const PrintAddonApplicationPage(),
        pageBuilder: GoTransitions.slide.toTop.call,
      ),
      GoRoute(
        path: AppPaths.printingOut.goRoute,
        name: AppPaths.printingOut.path,
        builder: (_, __) => const PrintingOutPage(),
        pageBuilder: GoTransitions.slide.toTop.call,
        routes: [
          GoRoute(
            path: AppPaths.printingInstruction.goRoute.substring(1),
            name: AppPaths.printingInstruction.path,
            builder: (_, __) => const PrintingInstructionPage(),
          ),
        ],
      ),
      GoRoute(
        path: AppPaths.thankCustomer.goRoute,
        name: AppPaths.thankCustomer.path,
        builder: (_, __) => const ThankCustomerPage(),
      ),
    ],
  );
}
