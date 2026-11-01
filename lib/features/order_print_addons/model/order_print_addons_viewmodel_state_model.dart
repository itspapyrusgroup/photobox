import 'package:collection/collection.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/model/transaction_photos_print_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_payment_invoice_model.dart';

part 'order_print_addons_viewmodel_state_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderPrintAddonsViewmodelStateModel
    with OrderPrintAddonsViewmodelStateModelMappable {
  const OrderPrintAddonsViewmodelStateModel({
    required this.transaction,
    required this.order,
    this.orderPaymentInvoice,
    this.photoSubmissionResponse,
    required this.applications,
  });

  final TransactionModel transaction;
  final OrderModel order;
  final OrderPaymentInvoiceModel? orderPaymentInvoice;
  final PhotosSubmitResponseModel? photoSubmissionResponse;
  final List<PrintAddonApplicationModel> applications;

  int get photoPaperQuota => _getAddonQty(PrintType.photoPaper);
  int get stickerQuota => _getAddonQty(PrintType.sticker);
  int get keyChainQuota => _getAddonQty(PrintType.keyChain);
  int get posterQuota => _getAddonQty(PrintType.poster);

  int get appliedPhotoPaperQty =>
      applications.fold<int>(0, (sum, e) => sum + e.photoPaperQty);
  int get appliedStickerQty =>
      applications.fold<int>(0, (sum, e) => sum + e.stickerQty);
  int get appliedKeyChainQty =>
      applications.fold<int>(0, (sum, e) => sum + e.keyChainQty);
  int get appliedPosterQty =>
      applications.fold<int>(0, (sum, e) => sum + e.posterQty);

  bool get isAllAddonsApplied =>
      appliedPhotoPaperQty == photoPaperQuota &&
      appliedStickerQty == stickerQuota &&
      appliedKeyChainQty == keyChainQuota &&
      appliedPosterQty == posterQuota;

  TransactionPhotosPrintModel get transactionPhotosPrint {
    final List<PhotoModel> defaultPrints = [];
    final List<PhotoModel> addonApplications = [];

    photoSubmissionResponse?.forEach((e) {
      defaultPrints.add(PhotoModel(
        photoId: e.photoId,
        photoUrl: e.photoUrl,
        printType: transaction.defaultPrints.printType,
        quantity: 1, // default prints are always 1 for each photo
      ));

      final application =
          applications.firstWhereOrNull((a) => a.photoId == e.photoId);

      if ((application?.photoPaperQty ?? 0) > 0) {
        addonApplications.add(PhotoModel(
          photoId: e.photoId,
          photoUrl: e.photoUrl,
          printType: PrintType.photoPaper,
          quantity: application!.photoPaperQty,
        ));
      }
      if ((application?.stickerQty ?? 0) > 0) {
        addonApplications.add(PhotoModel(
          photoId: e.photoId,
          photoUrl: e.photoUrl,
          printType: PrintType.sticker,
          quantity: application!.stickerQty,
        ));
      }
      if ((application?.keyChainQty ?? 0) > 0) {
        addonApplications.add(PhotoModel(
          photoId: e.photoId,
          photoUrl: e.photoUrl,
          printType: PrintType.keyChain,
          quantity: application!.keyChainQty,
        ));
      }
      if ((application?.posterQty ?? 0) > 0) {
        addonApplications.add(PhotoModel(
          photoId: e.photoId,
          photoUrl: e.photoUrl,
          printType: PrintType.poster,
          quantity: application!.posterQty,
        ));
      }
    });

    return TransactionPhotosPrintModel(
      transactionId: photoSubmissionResponse!.first.transactionId,
      defaultPrints: defaultPrints,
      addonPrints: addonApplications,
    );
  }

  int _getAddonQty(PrintType printType) {
    final qtyFromPackagePurchase =
        transaction.addonPrints.fold<int>(0, (prev, e) {
      if (e.printType == printType) {
        return prev + e.quantity;
      }
      return prev;
    });
    final qtyFromAddonOrder = order.addOns.fold<int>(0, (prev, e) {
      if (e.addon.addons.data.printType == printType) {
        return prev + e.addon.addons.data.quantity * e.quantity;
      }
      return prev;
    });
    return qtyFromPackagePurchase + qtyFromAddonOrder;
  }
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PrintAddonApplicationModel with PrintAddonApplicationModelMappable {
  const PrintAddonApplicationModel({
    required this.photoId,
    required this.photoUrl,
    this.photoPaperQty = 0,
    this.stickerQty = 0,
    this.keyChainQty = 0,
    this.posterQty = 0,
  });

  final String photoId;
  final String photoUrl;
  final int photoPaperQty;
  final int stickerQty;
  final int keyChainQty;
  final int posterQty;
}
