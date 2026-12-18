import 'package:go_router_paths/go_router_paths.dart';

class AppPaths {
  const AppPaths._();
  static Path get chooseBranch => Path('choose-branch');
  static Path get environmentConfiguration => Path('environment-configuration');
  static Path get boothConfiguration => Path('booth-configuration');
  static Path get serviceTypeConfiguration =>
      Path('service-type-configuration');
  static Path get systemStatus => Path('system-status');
  static Path get configurations => Path('configurations');
  static Path get customerHome => Path('customer-home');
  static Path get chooseProduct => Path('choose-product');
  static Path get orderPackageStatus => Path('order-package-status');
  static Path get prePhotosCaptureQrCodeScan =>
      Path('pre-photos-capture-qr-code-scan');
  static Path get photosCapture => Path('photos-capture');
  static Path get preEditingQrCodeScan => Path('pre-editing-qr-code-scan');
  static Path get choosePhotos => Path('choose-photos');
  static Path get chooseFilter => Path('choose-filter');
  static Path get chooseLayout => Path('choose-layout');
  static Path get chooseBackground => Path('choose-background');
  static Path get chooseStickers => Path('choose-stickers');
  static Path get editStudio => Path('edit-studio');
  static Path get review => Path('review');
  static Path get choosePrintAddons => Path('choose-print-addons');
  static Path get printAddonApplication => Path('print-addon-application');
  static Path get printingOut => Path('printing-out');
  static Path get printingInstruction => Path('printing-instruction');
  static Path get thankCustomer => Path('thank-customer');
}
