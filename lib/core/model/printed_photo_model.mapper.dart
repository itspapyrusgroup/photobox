// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'printed_photo_model.dart';

class PrintedPhotoModelMapper extends ClassMapperBase<PrintedPhotoModel> {
  PrintedPhotoModelMapper._();

  static PrintedPhotoModelMapper? _instance;
  static PrintedPhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PrintedPhotoModelMapper._());
      PrintTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PrintedPhotoModel';

  static String _$printQueueId(PrintedPhotoModel v) => v.printQueueId;
  static const Field<PrintedPhotoModel, String> _f$printQueueId =
      Field('printQueueId', _$printQueueId, key: 'print_queue_id');
  static String _$photoUrl(PrintedPhotoModel v) => v.photoUrl;
  static const Field<PrintedPhotoModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static String _$photoId(PrintedPhotoModel v) => v.photoId;
  static const Field<PrintedPhotoModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static PrintType _$printType(PrintedPhotoModel v) => v.printType;
  static const Field<PrintedPhotoModel, PrintType> _f$printType =
      Field('printType', _$printType, key: 'print_type');
  static int _$quantity(PrintedPhotoModel v) => v.quantity;
  static const Field<PrintedPhotoModel, int> _f$quantity =
      Field('quantity', _$quantity);

  @override
  final MappableFields<PrintedPhotoModel> fields = const {
    #printQueueId: _f$printQueueId,
    #photoUrl: _f$photoUrl,
    #photoId: _f$photoId,
    #printType: _f$printType,
    #quantity: _f$quantity,
  };

  static PrintedPhotoModel _instantiate(DecodingData data) {
    return PrintedPhotoModel(
        printQueueId: data.dec(_f$printQueueId),
        photoUrl: data.dec(_f$photoUrl),
        photoId: data.dec(_f$photoId),
        printType: data.dec(_f$printType),
        quantity: data.dec(_f$quantity));
  }

  @override
  final Function instantiate = _instantiate;

  static PrintedPhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PrintedPhotoModel>(map);
  }

  static PrintedPhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<PrintedPhotoModel>(json);
  }
}

mixin PrintedPhotoModelMappable {
  String toJson() {
    return PrintedPhotoModelMapper.ensureInitialized()
        .encodeJson<PrintedPhotoModel>(this as PrintedPhotoModel);
  }

  Map<String, dynamic> toMap() {
    return PrintedPhotoModelMapper.ensureInitialized()
        .encodeMap<PrintedPhotoModel>(this as PrintedPhotoModel);
  }

  PrintedPhotoModelCopyWith<PrintedPhotoModel, PrintedPhotoModel,
          PrintedPhotoModel>
      get copyWith => _PrintedPhotoModelCopyWithImpl(
          this as PrintedPhotoModel, $identity, $identity);
  @override
  String toString() {
    return PrintedPhotoModelMapper.ensureInitialized()
        .stringifyValue(this as PrintedPhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return PrintedPhotoModelMapper.ensureInitialized()
        .equalsValue(this as PrintedPhotoModel, other);
  }

  @override
  int get hashCode {
    return PrintedPhotoModelMapper.ensureInitialized()
        .hashValue(this as PrintedPhotoModel);
  }
}

extension PrintedPhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PrintedPhotoModel, $Out> {
  PrintedPhotoModelCopyWith<$R, PrintedPhotoModel, $Out>
      get $asPrintedPhotoModel =>
          $base.as((v, t, t2) => _PrintedPhotoModelCopyWithImpl(v, t, t2));
}

abstract class PrintedPhotoModelCopyWith<$R, $In extends PrintedPhotoModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? printQueueId,
      String? photoUrl,
      String? photoId,
      PrintType? printType,
      int? quantity});
  PrintedPhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PrintedPhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PrintedPhotoModel, $Out>
    implements PrintedPhotoModelCopyWith<$R, PrintedPhotoModel, $Out> {
  _PrintedPhotoModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PrintedPhotoModel> $mapper =
      PrintedPhotoModelMapper.ensureInitialized();
  @override
  $R call(
          {String? printQueueId,
          String? photoUrl,
          String? photoId,
          PrintType? printType,
          int? quantity}) =>
      $apply(FieldCopyWithData({
        if (printQueueId != null) #printQueueId: printQueueId,
        if (photoUrl != null) #photoUrl: photoUrl,
        if (photoId != null) #photoId: photoId,
        if (printType != null) #printType: printType,
        if (quantity != null) #quantity: quantity
      }));
  @override
  PrintedPhotoModel $make(CopyWithData data) => PrintedPhotoModel(
      printQueueId: data.get(#printQueueId, or: $value.printQueueId),
      photoUrl: data.get(#photoUrl, or: $value.photoUrl),
      photoId: data.get(#photoId, or: $value.photoId),
      printType: data.get(#printType, or: $value.printType),
      quantity: data.get(#quantity, or: $value.quantity));

  @override
  PrintedPhotoModelCopyWith<$R2, PrintedPhotoModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PrintedPhotoModelCopyWithImpl($value, $cast, t);
}
