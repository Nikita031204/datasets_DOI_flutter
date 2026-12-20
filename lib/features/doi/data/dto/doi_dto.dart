import 'package:json_annotation/json_annotation.dart';

part 'doi_dto.g.dart';

@JsonSerializable(checked: true, createToJson: false)
class DoiListDto {
  const DoiListDto({this.data = const []});

  factory DoiListDto.fromJson(Map<String, dynamic> json) =>
      _$DoiListDtoFromJson(json);

  final List<DoiDto> data;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiResponseDto {
  const DoiResponseDto({required this.data});

  factory DoiResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DoiResponseDtoFromJson(json);

  final DoiDto data;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiDto {
  const DoiDto({required this.id, required this.attributes});

  factory DoiDto.fromJson(Map<String, dynamic> json) => _$DoiDtoFromJson(json);

  final String id;
  final DoiAttributesDto attributes;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiAttributesDto {
  const DoiAttributesDto({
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

  factory DoiAttributesDto.fromJson(Map<String, dynamic> json) =>
      _$DoiAttributesDtoFromJson(json);

  final String? doi;
  final String? url;
  final List<DoiTitleDto> titles;
  final Object? publisher;
  final int? publicationYear;
  final List<DoiPersonDto> creators;
  final List<DoiPersonDto> contributors;
  final List<DoiDescriptionDto> descriptions;
  final List<DoiSubjectDto> subjects;
  final List<DoiDateDto> dates;
  final List<DoiRightsDto> rightsList;
  final List<RelatedIdentifierDto> relatedIdentifiers;
  final Map<String, String?> types;
  final String? language;
  final String? version;
  final List<String> sizes;
  final List<String> formats;
  final DoiContainerDto? container;
  final String? state;
  final bool? isActive;
  final int viewCount;
  final int downloadCount;
  final int citationCount;
  final int referenceCount;
  final DateTime? created;
  final DateTime? updated;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiTitleDto {
  const DoiTitleDto({this.title = '', this.titleType, this.lang});

  factory DoiTitleDto.fromJson(Map<String, dynamic> json) =>
      _$DoiTitleDtoFromJson(json);

  final String title;
  final String? titleType;
  final String? lang;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiPersonDto {
  const DoiPersonDto({
    this.name,
    this.givenName,
    this.familyName,
    this.affiliation = const [],
    this.contributorType,
  });

  factory DoiPersonDto.fromJson(Map<String, dynamic> json) =>
      _$DoiPersonDtoFromJson(json);

  final String? name;
  final String? givenName;
  final String? familyName;
  final List<Object?> affiliation;
  final String? contributorType;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiDescriptionDto {
  const DoiDescriptionDto({this.description = '', this.descriptionType});

  factory DoiDescriptionDto.fromJson(Map<String, dynamic> json) =>
      _$DoiDescriptionDtoFromJson(json);

  final String description;
  final String? descriptionType;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiSubjectDto {
  const DoiSubjectDto({this.subject = '', this.subjectScheme});

  factory DoiSubjectDto.fromJson(Map<String, dynamic> json) =>
      _$DoiSubjectDtoFromJson(json);

  final String subject;
  final String? subjectScheme;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiDateDto {
  const DoiDateDto({this.date = '', this.dateType});

  factory DoiDateDto.fromJson(Map<String, dynamic> json) =>
      _$DoiDateDtoFromJson(json);

  final String date;
  final String? dateType;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiRightsDto {
  const DoiRightsDto({this.rights = '', this.rightsUri});

  factory DoiRightsDto.fromJson(Map<String, dynamic> json) =>
      _$DoiRightsDtoFromJson(json);

  final String rights;
  final String? rightsUri;
}

@JsonSerializable(checked: true, createToJson: false)
class RelatedIdentifierDto {
  const RelatedIdentifierDto({
    this.relatedIdentifier = '',
    this.relatedIdentifierType,
    this.relationType,
    this.resourceTypeGeneral,
  });

  factory RelatedIdentifierDto.fromJson(Map<String, dynamic> json) =>
      _$RelatedIdentifierDtoFromJson(json);

  final String relatedIdentifier;
  final String? relatedIdentifierType;
  final String? relationType;
  final String? resourceTypeGeneral;
}

@JsonSerializable(checked: true, createToJson: false)
class DoiContainerDto {
  const DoiContainerDto({this.title, this.type, this.volume, this.issue});

  factory DoiContainerDto.fromJson(Map<String, dynamic> json) =>
      _$DoiContainerDtoFromJson(json);

  final String? title;
  final String? type;
  final String? volume;
  final String? issue;
}
