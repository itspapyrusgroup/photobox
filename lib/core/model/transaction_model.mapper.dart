// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction_model.dart';

class PrintTypeMapper extends EnumMapper<PrintType> {
  PrintTypeMapper._();

  static PrintTypeMapper? _instance;
  static PrintTypeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PrintTypeMapper._());
    }
    return _instance!;
  }

  static PrintType fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  PrintType decode(dynamic value) {
    switch (value) {
      case 'PHOTO_PAPER':
        return PrintType.photoPaper;
      case 'STICKER':
        return PrintType.sticker;
      case 'KEY_CHAIN':
        return PrintType.keyChain;
      case 'POSTER':
        return PrintType.poster;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(PrintType self) {
    switch (self) {
      case PrintType.photoPaper:
        return 'PHOTO_PAPER';
      case PrintType.sticker:
        return 'STICKER';
      case PrintType.keyChain:
        return 'KEY_CHAIN';
      case PrintType.poster:
        return 'POSTER';
    }
  }
}

extension PrintTypeMapperExtension on PrintType {
  String toValue() {
    PrintTypeMapper.ensureInitialized();
    return MapperContainer.globals.toValue<PrintType>(this) as String;
  }
}

class TransactionStatusMapper extends EnumMapper<TransactionStatus> {
  TransactionStatusMapper._();

  static TransactionStatusMapper? _instance;
  static TransactionStatusMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionStatusMapper._());
    }
    return _instance!;
  }

  static TransactionStatus fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  TransactionStatus decode(dynamic value) {
    switch (value) {
      case 'TAKE_PICTURE':
        return TransactionStatus.takePicture;
      case 'EDIT_PHOTO':
        return TransactionStatus.editPhoto;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(TransactionStatus self) {
    switch (self) {
      case TransactionStatus.takePicture:
        return 'TAKE_PICTURE';
      case TransactionStatus.editPhoto:
        return 'EDIT_PHOTO';
    }
  }
}

extension TransactionStatusMapperExtension on TransactionStatus {
  String toValue() {
    TransactionStatusMapper.ensureInitialized();
    return MapperContainer.globals.toValue<TransactionStatus>(this) as String;
  }
}

class TransactionModelMapper extends ClassMapperBase<TransactionModel> {
  TransactionModelMapper._();

  static TransactionModelMapper? _instance;
  static TransactionModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionModelMapper._());
      PhotoPrintModelMapper.ensureInitialized();
      TransactionStatusMapper.ensureInitialized();
      ServiceSettingsModelMapper.ensureInitialized();
      PhotoPathModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionModel';

  static List<PhotoPrintModel> _$addonPrints(TransactionModel v) =>
      v.addonPrints;
  static const Field<TransactionModel, List<PhotoPrintModel>> _f$addonPrints =
      Field('addonPrints', _$addonPrints, key: 'addon_prints');
  static int _$branchId(TransactionModel v) => v.branchId;
  static const Field<TransactionModel, int> _f$branchId =
      Field('branchId', _$branchId, key: 'branch_id');
  static String _$customerEmail(TransactionModel v) => v.customerEmail;
  static const Field<TransactionModel, String> _f$customerEmail =
      Field('customerEmail', _$customerEmail, key: 'customer_email');
  static String _$customerId(TransactionModel v) => v.customerId;
  static const Field<TransactionModel, String> _f$customerId =
      Field('customerId', _$customerId, key: 'customer_id');
  static String _$customerInstagram(TransactionModel v) => v.customerInstagram;
  static const Field<TransactionModel, String> _f$customerInstagram = Field(
      'customerInstagram', _$customerInstagram,
      key: 'customer_instagram');
  static String _$customerName(TransactionModel v) => v.customerName;
  static const Field<TransactionModel, String> _f$customerName =
      Field('customerName', _$customerName, key: 'customer_name');
  static String _$customerPhone(TransactionModel v) => v.customerPhone;
  static const Field<TransactionModel, String> _f$customerPhone =
      Field('customerPhone', _$customerPhone, key: 'customer_phone');
  static int _$packageId(TransactionModel v) => v.packageId;
  static const Field<TransactionModel, int> _f$packageId =
      Field('packageId', _$packageId, key: 'package_id');
  static PhotoPrintModel _$defaultPrints(TransactionModel v) => v.defaultPrints;
  static const Field<TransactionModel, PhotoPrintModel> _f$defaultPrints =
      Field('defaultPrints', _$defaultPrints, key: 'default_prints');
  static String _$transactionCode(TransactionModel v) => v.transactionCode;
  static const Field<TransactionModel, String> _f$transactionCode =
      Field('transactionCode', _$transactionCode, key: 'transaction_code');
  static String _$transactionId(TransactionModel v) => v.transactionId;
  static const Field<TransactionModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static TransactionStatus _$transactionStatus(TransactionModel v) =>
      v.transactionStatus;
  static const Field<TransactionModel, TransactionStatus> _f$transactionStatus =
      Field('transactionStatus', _$transactionStatus,
          key: 'transaction_status');
  static ServiceSettingsModel _$serviceSettings(TransactionModel v) =>
      v.serviceSettings;
  static const Field<TransactionModel, ServiceSettingsModel>
      _f$serviceSettings =
      Field('serviceSettings', _$serviceSettings, key: 'service_settings');
  static List<PhotoPathModel>? _$photos(TransactionModel v) => v.photos;
  static const Field<TransactionModel, List<PhotoPathModel>> _f$photos =
      Field('photos', _$photos, opt: true);

  @override
  final MappableFields<TransactionModel> fields = const {
    #addonPrints: _f$addonPrints,
    #branchId: _f$branchId,
    #customerEmail: _f$customerEmail,
    #customerId: _f$customerId,
    #customerInstagram: _f$customerInstagram,
    #customerName: _f$customerName,
    #customerPhone: _f$customerPhone,
    #packageId: _f$packageId,
    #defaultPrints: _f$defaultPrints,
    #transactionCode: _f$transactionCode,
    #transactionId: _f$transactionId,
    #transactionStatus: _f$transactionStatus,
    #serviceSettings: _f$serviceSettings,
    #photos: _f$photos,
  };

  static TransactionModel _instantiate(DecodingData data) {
    return TransactionModel(
        addonPrints: data.dec(_f$addonPrints),
        branchId: data.dec(_f$branchId),
        customerEmail: data.dec(_f$customerEmail),
        customerId: data.dec(_f$customerId),
        customerInstagram: data.dec(_f$customerInstagram),
        customerName: data.dec(_f$customerName),
        customerPhone: data.dec(_f$customerPhone),
        packageId: data.dec(_f$packageId),
        defaultPrints: data.dec(_f$defaultPrints),
        transactionCode: data.dec(_f$transactionCode),
        transactionId: data.dec(_f$transactionId),
        transactionStatus: data.dec(_f$transactionStatus),
        serviceSettings: data.dec(_f$serviceSettings),
        photos: data.dec(_f$photos));
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionModel>(map);
  }

  static TransactionModel fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionModel>(json);
  }
}

mixin TransactionModelMappable {
  String toJson() {
    return TransactionModelMapper.ensureInitialized()
        .encodeJson<TransactionModel>(this as TransactionModel);
  }

  Map<String, dynamic> toMap() {
    return TransactionModelMapper.ensureInitialized()
        .encodeMap<TransactionModel>(this as TransactionModel);
  }

  TransactionModelCopyWith<TransactionModel, TransactionModel, TransactionModel>
      get copyWith => _TransactionModelCopyWithImpl(
          this as TransactionModel, $identity, $identity);
  @override
  String toString() {
    return TransactionModelMapper.ensureInitialized()
        .stringifyValue(this as TransactionModel);
  }

  @override
  bool operator ==(Object other) {
    return TransactionModelMapper.ensureInitialized()
        .equalsValue(this as TransactionModel, other);
  }

  @override
  int get hashCode {
    return TransactionModelMapper.ensureInitialized()
        .hashValue(this as TransactionModel);
  }
}

extension TransactionModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionModel, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, $Out>
      get $asTransactionModel =>
          $base.as((v, t, t2) => _TransactionModelCopyWithImpl(v, t, t2));
}

abstract class TransactionModelCopyWith<$R, $In extends TransactionModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, PhotoPrintModel,
          PhotoPrintModelCopyWith<$R, PhotoPrintModel, PhotoPrintModel>>
      get addonPrints;
  PhotoPrintModelCopyWith<$R, PhotoPrintModel, PhotoPrintModel>
      get defaultPrints;
  ServiceSettingsModelCopyWith<$R, ServiceSettingsModel, ServiceSettingsModel>
      get serviceSettings;
  ListCopyWith<$R, PhotoPathModel,
      PhotoPathModelCopyWith<$R, PhotoPathModel, PhotoPathModel>>? get photos;
  $R call(
      {List<PhotoPrintModel>? addonPrints,
      int? branchId,
      String? customerEmail,
      String? customerId,
      String? customerInstagram,
      String? customerName,
      String? customerPhone,
      int? packageId,
      PhotoPrintModel? defaultPrints,
      String? transactionCode,
      String? transactionId,
      TransactionStatus? transactionStatus,
      ServiceSettingsModel? serviceSettings,
      List<PhotoPathModel>? photos});
  TransactionModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _TransactionModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionModel, $Out>
    implements TransactionModelCopyWith<$R, TransactionModel, $Out> {
  _TransactionModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionModel> $mapper =
      TransactionModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, PhotoPrintModel,
          PhotoPrintModelCopyWith<$R, PhotoPrintModel, PhotoPrintModel>>
      get addonPrints => ListCopyWith($value.addonPrints,
          (v, t) => v.copyWith.$chain(t), (v) => call(addonPrints: v));
  @override
  PhotoPrintModelCopyWith<$R, PhotoPrintModel, PhotoPrintModel>
      get defaultPrints =>
          $value.defaultPrints.copyWith.$chain((v) => call(defaultPrints: v));
  @override
  ServiceSettingsModelCopyWith<$R, ServiceSettingsModel, ServiceSettingsModel>
      get serviceSettings => $value.serviceSettings.copyWith
          .$chain((v) => call(serviceSettings: v));
  @override
  ListCopyWith<$R, PhotoPathModel,
          PhotoPathModelCopyWith<$R, PhotoPathModel, PhotoPathModel>>?
      get photos => $value.photos != null
          ? ListCopyWith($value.photos!, (v, t) => v.copyWith.$chain(t),
              (v) => call(photos: v))
          : null;
  @override
  $R call(
          {List<PhotoPrintModel>? addonPrints,
          int? branchId,
          String? customerEmail,
          String? customerId,
          String? customerInstagram,
          String? customerName,
          String? customerPhone,
          int? packageId,
          PhotoPrintModel? defaultPrints,
          String? transactionCode,
          String? transactionId,
          TransactionStatus? transactionStatus,
          ServiceSettingsModel? serviceSettings,
          Object? photos = $none}) =>
      $apply(FieldCopyWithData({
        if (addonPrints != null) #addonPrints: addonPrints,
        if (branchId != null) #branchId: branchId,
        if (customerEmail != null) #customerEmail: customerEmail,
        if (customerId != null) #customerId: customerId,
        if (customerInstagram != null) #customerInstagram: customerInstagram,
        if (customerName != null) #customerName: customerName,
        if (customerPhone != null) #customerPhone: customerPhone,
        if (packageId != null) #packageId: packageId,
        if (defaultPrints != null) #defaultPrints: defaultPrints,
        if (transactionCode != null) #transactionCode: transactionCode,
        if (transactionId != null) #transactionId: transactionId,
        if (transactionStatus != null) #transactionStatus: transactionStatus,
        if (serviceSettings != null) #serviceSettings: serviceSettings,
        if (photos != $none) #photos: photos
      }));
  @override
  TransactionModel $make(CopyWithData data) => TransactionModel(
      addonPrints: data.get(#addonPrints, or: $value.addonPrints),
      branchId: data.get(#branchId, or: $value.branchId),
      customerEmail: data.get(#customerEmail, or: $value.customerEmail),
      customerId: data.get(#customerId, or: $value.customerId),
      customerInstagram:
          data.get(#customerInstagram, or: $value.customerInstagram),
      customerName: data.get(#customerName, or: $value.customerName),
      customerPhone: data.get(#customerPhone, or: $value.customerPhone),
      packageId: data.get(#packageId, or: $value.packageId),
      defaultPrints: data.get(#defaultPrints, or: $value.defaultPrints),
      transactionCode: data.get(#transactionCode, or: $value.transactionCode),
      transactionId: data.get(#transactionId, or: $value.transactionId),
      transactionStatus:
          data.get(#transactionStatus, or: $value.transactionStatus),
      serviceSettings: data.get(#serviceSettings, or: $value.serviceSettings),
      photos: data.get(#photos, or: $value.photos));

  @override
  TransactionModelCopyWith<$R2, TransactionModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _TransactionModelCopyWithImpl($value, $cast, t);
}

class PhotoPrintModelMapper extends ClassMapperBase<PhotoPrintModel> {
  PhotoPrintModelMapper._();

  static PhotoPrintModelMapper? _instance;
  static PhotoPrintModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PhotoPrintModelMapper._());
      PrintTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoPrintModel';

  static PrintType _$printType(PhotoPrintModel v) => v.printType;
  static const Field<PhotoPrintModel, PrintType> _f$printType =
      Field('printType', _$printType, key: 'print_type');
  static int _$quantity(PhotoPrintModel v) => v.quantity;
  static const Field<PhotoPrintModel, int> _f$quantity =
      Field('quantity', _$quantity);

  @override
  final MappableFields<PhotoPrintModel> fields = const {
    #printType: _f$printType,
    #quantity: _f$quantity,
  };

  static PhotoPrintModel _instantiate(DecodingData data) {
    return PhotoPrintModel(
        printType: data.dec(_f$printType), quantity: data.dec(_f$quantity));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotoPrintModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotoPrintModel>(map);
  }

  static PhotoPrintModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotoPrintModel>(json);
  }
}

mixin PhotoPrintModelMappable {
  String toJson() {
    return PhotoPrintModelMapper.ensureInitialized()
        .encodeJson<PhotoPrintModel>(this as PhotoPrintModel);
  }

  Map<String, dynamic> toMap() {
    return PhotoPrintModelMapper.ensureInitialized()
        .encodeMap<PhotoPrintModel>(this as PhotoPrintModel);
  }

  PhotoPrintModelCopyWith<PhotoPrintModel, PhotoPrintModel, PhotoPrintModel>
      get copyWith => _PhotoPrintModelCopyWithImpl(
          this as PhotoPrintModel, $identity, $identity);
  @override
  String toString() {
    return PhotoPrintModelMapper.ensureInitialized()
        .stringifyValue(this as PhotoPrintModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotoPrintModelMapper.ensureInitialized()
        .equalsValue(this as PhotoPrintModel, other);
  }

  @override
  int get hashCode {
    return PhotoPrintModelMapper.ensureInitialized()
        .hashValue(this as PhotoPrintModel);
  }
}

extension PhotoPrintModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotoPrintModel, $Out> {
  PhotoPrintModelCopyWith<$R, PhotoPrintModel, $Out> get $asPhotoPrintModel =>
      $base.as((v, t, t2) => _PhotoPrintModelCopyWithImpl(v, t, t2));
}

abstract class PhotoPrintModelCopyWith<$R, $In extends PhotoPrintModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({PrintType? printType, int? quantity});
  PhotoPrintModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotoPrintModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotoPrintModel, $Out>
    implements PhotoPrintModelCopyWith<$R, PhotoPrintModel, $Out> {
  _PhotoPrintModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotoPrintModel> $mapper =
      PhotoPrintModelMapper.ensureInitialized();
  @override
  $R call({PrintType? printType, int? quantity}) => $apply(FieldCopyWithData({
        if (printType != null) #printType: printType,
        if (quantity != null) #quantity: quantity
      }));
  @override
  PhotoPrintModel $make(CopyWithData data) => PhotoPrintModel(
      printType: data.get(#printType, or: $value.printType),
      quantity: data.get(#quantity, or: $value.quantity));

  @override
  PhotoPrintModelCopyWith<$R2, PhotoPrintModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoPrintModelCopyWithImpl($value, $cast, t);
}

class ServiceSettingsModelMapper extends ClassMapperBase<ServiceSettingsModel> {
  ServiceSettingsModelMapper._();

  static ServiceSettingsModelMapper? _instance;
  static ServiceSettingsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ServiceSettingsModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ServiceSettingsModel';

  static int? _$maxPhotos(ServiceSettingsModel v) => v.maxPhotos;
  static const Field<ServiceSettingsModel, int> _f$maxPhotos =
      Field('maxPhotos', _$maxPhotos, key: 'max_photos', opt: true);
  static int _$sessionTimeout(ServiceSettingsModel v) => v.sessionTimeout;
  static const Field<ServiceSettingsModel, int> _f$sessionTimeout =
      Field('sessionTimeout', _$sessionTimeout, key: 'session_timeout');
  static int _$captureDelay(ServiceSettingsModel v) => v.captureDelay;
  static const Field<ServiceSettingsModel, int> _f$captureDelay =
      Field('captureDelay', _$captureDelay, key: 'capture_delay');
  static bool? _$continuousCapturing(ServiceSettingsModel v) =>
      v.continuousCapturing;
  static const Field<ServiceSettingsModel, bool> _f$continuousCapturing = Field(
      'continuousCapturing', _$continuousCapturing,
      key: 'continuous_capturing');
  static int _$previewTimeout(ServiceSettingsModel v) => v.previewTimeout;
  static const Field<ServiceSettingsModel, int> _f$previewTimeout =
      Field('previewTimeout', _$previewTimeout, key: 'preview_timeout');
  static int _$retryLimit(ServiceSettingsModel v) => v.retryLimit;
  static const Field<ServiceSettingsModel, int> _f$retryLimit =
      Field('retryLimit', _$retryLimit, key: 'retry_limit');
  static int _$editablePhotos(ServiceSettingsModel v) => v.editablePhotos;
  static const Field<ServiceSettingsModel, int> _f$editablePhotos =
      Field('editablePhotos', _$editablePhotos, key: 'editable_photos');
  static String _$canvasSize(ServiceSettingsModel v) => v.canvasSize;
  static const Field<ServiceSettingsModel, String> _f$canvasSize =
      Field('canvasSize', _$canvasSize, key: 'canvas_size');
  static int _$editDuration(ServiceSettingsModel v) => v.editDuration;
  static const Field<ServiceSettingsModel, int> _f$editDuration =
      Field('editDuration', _$editDuration, key: 'edit_duration');
  static int _$selectLimit(ServiceSettingsModel v) => v.selectLimit;
  static const Field<ServiceSettingsModel, int> _f$selectLimit =
      Field('selectLimit', _$selectLimit, key: 'select_limit');

  @override
  final MappableFields<ServiceSettingsModel> fields = const {
    #maxPhotos: _f$maxPhotos,
    #sessionTimeout: _f$sessionTimeout,
    #captureDelay: _f$captureDelay,
    #continuousCapturing: _f$continuousCapturing,
    #previewTimeout: _f$previewTimeout,
    #retryLimit: _f$retryLimit,
    #editablePhotos: _f$editablePhotos,
    #canvasSize: _f$canvasSize,
    #editDuration: _f$editDuration,
    #selectLimit: _f$selectLimit,
  };

  static ServiceSettingsModel _instantiate(DecodingData data) {
    return ServiceSettingsModel(
        maxPhotos: data.dec(_f$maxPhotos),
        sessionTimeout: data.dec(_f$sessionTimeout),
        captureDelay: data.dec(_f$captureDelay),
        continuousCapturing: data.dec(_f$continuousCapturing),
        previewTimeout: data.dec(_f$previewTimeout),
        retryLimit: data.dec(_f$retryLimit),
        editablePhotos: data.dec(_f$editablePhotos),
        canvasSize: data.dec(_f$canvasSize),
        editDuration: data.dec(_f$editDuration),
        selectLimit: data.dec(_f$selectLimit));
  }

  @override
  final Function instantiate = _instantiate;

  static ServiceSettingsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ServiceSettingsModel>(map);
  }

  static ServiceSettingsModel fromJson(String json) {
    return ensureInitialized().decodeJson<ServiceSettingsModel>(json);
  }
}

mixin ServiceSettingsModelMappable {
  String toJson() {
    return ServiceSettingsModelMapper.ensureInitialized()
        .encodeJson<ServiceSettingsModel>(this as ServiceSettingsModel);
  }

  Map<String, dynamic> toMap() {
    return ServiceSettingsModelMapper.ensureInitialized()
        .encodeMap<ServiceSettingsModel>(this as ServiceSettingsModel);
  }

  ServiceSettingsModelCopyWith<ServiceSettingsModel, ServiceSettingsModel,
          ServiceSettingsModel>
      get copyWith => _ServiceSettingsModelCopyWithImpl(
          this as ServiceSettingsModel, $identity, $identity);
  @override
  String toString() {
    return ServiceSettingsModelMapper.ensureInitialized()
        .stringifyValue(this as ServiceSettingsModel);
  }

  @override
  bool operator ==(Object other) {
    return ServiceSettingsModelMapper.ensureInitialized()
        .equalsValue(this as ServiceSettingsModel, other);
  }

  @override
  int get hashCode {
    return ServiceSettingsModelMapper.ensureInitialized()
        .hashValue(this as ServiceSettingsModel);
  }
}

extension ServiceSettingsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ServiceSettingsModel, $Out> {
  ServiceSettingsModelCopyWith<$R, ServiceSettingsModel, $Out>
      get $asServiceSettingsModel =>
          $base.as((v, t, t2) => _ServiceSettingsModelCopyWithImpl(v, t, t2));
}

abstract class ServiceSettingsModelCopyWith<
    $R,
    $In extends ServiceSettingsModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? maxPhotos,
      int? sessionTimeout,
      int? captureDelay,
      bool? continuousCapturing,
      int? previewTimeout,
      int? retryLimit,
      int? editablePhotos,
      String? canvasSize,
      int? editDuration,
      int? selectLimit});
  ServiceSettingsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _ServiceSettingsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ServiceSettingsModel, $Out>
    implements ServiceSettingsModelCopyWith<$R, ServiceSettingsModel, $Out> {
  _ServiceSettingsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ServiceSettingsModel> $mapper =
      ServiceSettingsModelMapper.ensureInitialized();
  @override
  $R call(
          {Object? maxPhotos = $none,
          int? sessionTimeout,
          int? captureDelay,
          Object? continuousCapturing = $none,
          int? previewTimeout,
          int? retryLimit,
          int? editablePhotos,
          String? canvasSize,
          int? editDuration,
          int? selectLimit}) =>
      $apply(FieldCopyWithData({
        if (maxPhotos != $none) #maxPhotos: maxPhotos,
        if (sessionTimeout != null) #sessionTimeout: sessionTimeout,
        if (captureDelay != null) #captureDelay: captureDelay,
        if (continuousCapturing != $none)
          #continuousCapturing: continuousCapturing,
        if (previewTimeout != null) #previewTimeout: previewTimeout,
        if (retryLimit != null) #retryLimit: retryLimit,
        if (editablePhotos != null) #editablePhotos: editablePhotos,
        if (canvasSize != null) #canvasSize: canvasSize,
        if (editDuration != null) #editDuration: editDuration,
        if (selectLimit != null) #selectLimit: selectLimit
      }));
  @override
  ServiceSettingsModel $make(CopyWithData data) => ServiceSettingsModel(
      maxPhotos: data.get(#maxPhotos, or: $value.maxPhotos),
      sessionTimeout: data.get(#sessionTimeout, or: $value.sessionTimeout),
      captureDelay: data.get(#captureDelay, or: $value.captureDelay),
      continuousCapturing:
          data.get(#continuousCapturing, or: $value.continuousCapturing),
      previewTimeout: data.get(#previewTimeout, or: $value.previewTimeout),
      retryLimit: data.get(#retryLimit, or: $value.retryLimit),
      editablePhotos: data.get(#editablePhotos, or: $value.editablePhotos),
      canvasSize: data.get(#canvasSize, or: $value.canvasSize),
      editDuration: data.get(#editDuration, or: $value.editDuration),
      selectLimit: data.get(#selectLimit, or: $value.selectLimit));

  @override
  ServiceSettingsModelCopyWith<$R2, ServiceSettingsModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _ServiceSettingsModelCopyWithImpl($value, $cast, t);
}
