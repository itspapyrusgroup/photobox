import 'dart:convert';

class LayoutModel {
  final int layoutId;
  final String name;
  final TemplateContainerModel template;
  final String? layoutPreview;
  final int? pose;

  const LayoutModel({
    required this.layoutId,
    required this.name,
    required this.template,
    this.layoutPreview,
    this.pose,
  });

  factory LayoutModel.fromMap(Map<String, dynamic> map) {
    return LayoutModel(
      layoutId: map['layout_id'] as int,
      name: map['name'] as String,
      template: TemplateContainerModel.fromMap(
          map['template']['Template'] as Map<String, dynamic>),
      layoutPreview: map['layout_preview'] as String?,
      pose: map['pose'] != null ? map['pose'] as int : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'layout_id': layoutId,
      'name': name,
      'template': {
        'Template': template.toMap(),
      },
      'layout_preview': layoutPreview,
      'pose': pose,
    };
  }

  factory LayoutModel.fromJson(String source) =>
      LayoutModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  LayoutModel copyWith({
    int? layoutId,
    String? name,
    TemplateContainerModel? template,
    String? layoutPreview,
    int? pose,
    String? updatedAt,
    String? updatedBy,
  }) {
    return LayoutModel(
      layoutId: layoutId ?? this.layoutId,
      name: name ?? this.name,
      template: template ?? this.template,
      layoutPreview: layoutPreview ?? this.layoutPreview,
      pose: pose ?? this.pose,
    );
  }
}

class TemplateContainerModel {
  final TemplateModel template;
  final ElementsModel elements;

  const TemplateContainerModel({
    required this.template,
    required this.elements,
  });

  factory TemplateContainerModel.fromMap(Map<String, dynamic> map) {
    return TemplateContainerModel(
      template: TemplateModel.fromMap(map[r'$'] as Map<String, dynamic>),
      elements: ElementsModel.fromMap(map['Elements'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      r'$': template.toMap(),
      'Elements': elements.toMap(),
    };
  }

  factory TemplateContainerModel.fromJson(String source) =>
      TemplateContainerModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  TemplateContainerModel copyWith({
    TemplateModel? template,
    ElementsModel? elements,
  }) {
    return TemplateContainerModel(
      template: template ?? this.template,
      elements: elements ?? this.elements,
    );
  }
}

class TemplateModel {
  final String backgroundColor;
  final int height;
  final int width;

  const TemplateModel({
    required this.backgroundColor,
    required this.height,
    required this.width,
  });

  factory TemplateModel.fromMap(Map<String, dynamic> map) {
    return TemplateModel(
      backgroundColor: map['BackgroundColor'] as String,
      height: map['Height'] as int,
      width: map['Width'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'BackgroundColor': backgroundColor,
      'Height': height,
      'Width': width,
    };
  }

  factory TemplateModel.fromJson(String source) =>
      TemplateModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  TemplateModel copyWith({
    String? backgroundColor,
    int? height,
    int? width,
  }) {
    return TemplateModel(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      height: height ?? this.height,
      width: width ?? this.width,
    );
  }
}

class ElementsModel {
  final TemplateImageModel image;
  final List<TemplatePhotoModel> photo;

  const ElementsModel({
    required this.image,
    required this.photo,
  });

  factory ElementsModel.fromMap(Map<String, dynamic> map) {
    return ElementsModel(
      image: TemplateImageModel.fromMap(
        map['Image'] is Map<String, dynamic> && map['Image'].containsKey(r'$')
            ? map['Image'][r'$'] as Map<String, dynamic>
            : map['Image'] as Map<String, dynamic>,
      ),
      photo: map['Photo'] != null
          ? List<TemplatePhotoModel>.from((map['Photo'] as List).map((x) =>
              TemplatePhotoModel.fromMap(
                  x is Map<String, dynamic> && x.containsKey(r'$')
                      ? x[r'$'] as Map<String, dynamic>
                      : x as Map<String, dynamic>)))
          : [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'Image': image.toMap(),
      'Photo': photo.map((x) => x.toMap()).toList(),
    };
  }

  factory ElementsModel.fromJson(String source) =>
      ElementsModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  ElementsModel copyWith({
    TemplateImageModel? image,
    List<TemplatePhotoModel>? photo,
  }) {
    return ElementsModel(
      image: image ?? this.image,
      photo: photo ?? this.photo,
    );
  }
}

class TemplateImageModel {
  final int height;
  final int left;
  final String shadowColor;
  final int shadowDepth;
  final bool shadowEnabled;
  final int shadowRadius;
  final int top;
  final int width;
  final int zIndex;

  const TemplateImageModel({
    required this.height,
    required this.left,
    required this.shadowColor,
    required this.shadowDepth,
    required this.shadowEnabled,
    required this.shadowRadius,
    required this.top,
    required this.width,
    required this.zIndex,
  });

  factory TemplateImageModel.fromMap(Map<String, dynamic> map) {
    return TemplateImageModel(
      height: map['Height'] as int,
      left: map['Left'] as int,
      shadowColor: map['ShadowColor'] as String,
      shadowDepth: map['ShadowDepth'] as int,
      shadowEnabled: map['ShadowEnabled'] as bool,
      shadowRadius: map['ShadowRadius'] as int,
      top: map['Top'] as int,
      width: map['Width'] as int,
      zIndex: map['ZIndex'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'Height': height,
      'Left': left,
      'ShadowColor': shadowColor,
      'ShadowDepth': shadowDepth,
      'ShadowEnabled': shadowEnabled,
      'ShadowRadius': shadowRadius,
      'Top': top,
      'Width': width,
      'ZIndex': zIndex,
    };
  }

  factory TemplateImageModel.fromJson(String source) =>
      TemplateImageModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  TemplateImageModel copyWith({
    int? height,
    int? left,
    String? shadowColor,
    int? shadowDepth,
    bool? shadowEnabled,
    int? shadowRadius,
    int? top,
    int? width,
    int? zIndex,
  }) {
    return TemplateImageModel(
      height: height ?? this.height,
      left: left ?? this.left,
      shadowColor: shadowColor ?? this.shadowColor,
      shadowDepth: shadowDepth ?? this.shadowDepth,
      shadowEnabled: shadowEnabled ?? this.shadowEnabled,
      shadowRadius: shadowRadius ?? this.shadowRadius,
      top: top ?? this.top,
      width: width ?? this.width,
      zIndex: zIndex ?? this.zIndex,
    );
  }
}

class TemplatePhotoModel {
  final int height;
  final int left;
  final int photoNumber;
  final String shadowColor;
  final int shadowDepth;
  final bool shadowEnabled;
  final int shadowRadius;
  final int top;
  final int width;
  final int zIndex;

  const TemplatePhotoModel({
    required this.height,
    required this.left,
    required this.photoNumber,
    required this.shadowColor,
    required this.shadowDepth,
    required this.shadowEnabled,
    required this.shadowRadius,
    required this.top,
    required this.width,
    required this.zIndex,
  });

  factory TemplatePhotoModel.fromMap(Map<String, dynamic> map) {
    return TemplatePhotoModel(
      height: map['Height'] as int,
      left: map['Left'] as int,
      photoNumber: map['PhotoNumber'] as int,
      shadowColor: map['ShadowColor'] as String,
      shadowDepth: map['ShadowDepth'] as int,
      shadowEnabled: map['ShadowEnabled'] as bool,
      shadowRadius: map['ShadowRadius'] as int,
      top: map['Top'] as int,
      width: map['Width'] as int,
      zIndex: map['ZIndex'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'Height': height,
      'Left': left,
      'PhotoNumber': photoNumber,
      'ShadowColor': shadowColor,
      'ShadowDepth': shadowDepth,
      'ShadowEnabled': shadowEnabled,
      'ShadowRadius': shadowRadius,
      'Top': top,
      'Width': width,
      'ZIndex': zIndex,
    };
  }

  factory TemplatePhotoModel.fromJson(String source) =>
      TemplatePhotoModel.fromMap(json.decode(source));
  String toJson() => json.encode(toMap());

  TemplatePhotoModel copyWith({
    int? height,
    int? left,
    int? photoNumber,
    String? shadowColor,
    int? shadowDepth,
    bool? shadowEnabled,
    int? shadowRadius,
    int? top,
    int? width,
    int? zIndex,
  }) {
    return TemplatePhotoModel(
      height: height ?? this.height,
      left: left ?? this.left,
      photoNumber: photoNumber ?? this.photoNumber,
      shadowColor: shadowColor ?? this.shadowColor,
      shadowDepth: shadowDepth ?? this.shadowDepth,
      shadowEnabled: shadowEnabled ?? this.shadowEnabled,
      shadowRadius: shadowRadius ?? this.shadowRadius,
      top: top ?? this.top,
      width: width ?? this.width,
      zIndex: zIndex ?? this.zIndex,
    );
  }
}
