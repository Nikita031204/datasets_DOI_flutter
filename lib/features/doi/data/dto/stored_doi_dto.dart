import 'package:json_annotation/json_annotation.dart';

part 'stored_doi_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class StoredDoiDto {
  const StoredDoiDto({required this.id, required this.attributes});

  factory StoredDoiDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiDtoFromJson(json);

  final String id;
  final StoredDoiAttributesDto attributes;
  Map<String, dynamic> toJson() => _$StoredDoiDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiAttributesDto {
  const StoredDoiAttributesDto({
    this.doi,
    this.url,
    this.titles = const [],
    this.publisher,
    this.publicationYear,
    this.creators = const [],
    this.contributors = const [],
    this.descriptions = const [],
    this.subjects = const [],
    this.dates = const [],
    this.rightsList = const [],
    this.relatedIdentifiers = const [],
    this.types = const {},
    this.language,
    this.version,
    this.sizes = const [],
    this.formats = const [],
    this.container,
    this.state,
    this.isActive,
    this.viewCount = 0,
    this.downloadCount = 0,
    this.citationCount = 0,
    this.referenceCount = 0,
    this.created,
    this.updated,
  });

  factory StoredDoiAttributesDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiAttributesDtoFromJson(json);

  final String? doi;
  final String? url;
  final List<StoredDoiTitleDto> titles;
  final Object? publisher;
  final int? publicationYear;
  final List<StoredDoiPersonDto> creators;
  final List<StoredDoiPersonDto> contributors;
  final List<StoredDoiDescriptionDto> descriptions;
  final List<StoredDoiSubjectDto> subjects;
  final List<StoredDoiDateDto> dates;
  final List<StoredDoiRightsDto> rightsList;
  final List<StoredRelatedIdentifierDto> relatedIdentifiers;
  final Map<String, String?> types;
  final String? language;
  final String? version;
  final List<String> sizes;
  final List<String> formats;
  final StoredDoiContainerDto? container;
  final String? state;
  final bool? isActive;
  final int viewCount;
  final int downloadCount;
  final int citationCount;
  final int referenceCount;
  final DateTime? created;
  final DateTime? updated;
  Map<String, dynamic> toJson() => _$StoredDoiAttributesDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiTitleDto {
  const StoredDoiTitleDto({this.title = '', this.titleType, this.lang});

  factory StoredDoiTitleDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiTitleDtoFromJson(json);

  final String title;
  final String? titleType;
  final String? lang;
  Map<String, dynamic> toJson() => _$StoredDoiTitleDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiPersonDto {
  const StoredDoiPersonDto({
    this.name,
    this.givenName,
    this.familyName,
    this.affiliation = const [],
    this.contributorType,
  });

  factory StoredDoiPersonDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiPersonDtoFromJson(json);

  final String? name;
  final String? givenName;
  final String? familyName;
  final List<Object?> affiliation;
  final String? contributorType;
  Map<String, dynamic> toJson() => _$StoredDoiPersonDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiDescriptionDto {
  const StoredDoiDescriptionDto({this.description = '', this.descriptionType});

  factory StoredDoiDescriptionDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiDescriptionDtoFromJson(json);

  final String description;
  final String? descriptionType;
  Map<String, dynamic> toJson() => _$StoredDoiDescriptionDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiSubjectDto {
  const StoredDoiSubjectDto({this.subject = '', this.subjectScheme});

  factory StoredDoiSubjectDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiSubjectDtoFromJson(json);

  final String subject;
  final String? subjectScheme;
  Map<String, dynamic> toJson() => _$StoredDoiSubjectDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiDateDto {
  const StoredDoiDateDto({this.date = '', this.dateType});

  factory StoredDoiDateDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiDateDtoFromJson(json);

  final String date;
  final String? dateType;
  Map<String, dynamic> toJson() => _$StoredDoiDateDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiRightsDto {
  const StoredDoiRightsDto({this.rights = '', this.rightsUri});

  factory StoredDoiRightsDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiRightsDtoFromJson(json);

  final String rights;
  final String? rightsUri;
  Map<String, dynamic> toJson() => _$StoredDoiRightsDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredRelatedIdentifierDto {
  const StoredRelatedIdentifierDto({
    this.relatedIdentifier = '',
    this.relatedIdentifierType,
    this.relationType,
    this.resourceTypeGeneral,
  });

  factory StoredRelatedIdentifierDto.fromJson(Map<String, dynamic> json) =>
      _$StoredRelatedIdentifierDtoFromJson(json);

  final String relatedIdentifier;
  final String? relatedIdentifierType;
  final String? relationType;
  final String? resourceTypeGeneral;
  Map<String, dynamic> toJson() => _$StoredRelatedIdentifierDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StoredDoiContainerDto {
  const StoredDoiContainerDto({this.title, this.type, this.volume, this.issue});

  factory StoredDoiContainerDto.fromJson(Map<String, dynamic> json) =>
      _$StoredDoiContainerDtoFromJson(json);

  final String? title;
  final String? type;
  final String? volume;
  final String? issue;
  Map<String, dynamic> toJson() => _$StoredDoiContainerDtoToJson(this);
}
