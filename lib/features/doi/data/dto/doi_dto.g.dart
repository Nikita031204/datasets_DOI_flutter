// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doi_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoiListDto _$DoiListDtoFromJson(Map<String, dynamic> json) => DoiListDto(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => DoiDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

DoiResponseDto _$DoiResponseDtoFromJson(Map<String, dynamic> json) =>
    DoiResponseDto(data: DoiDto.fromJson(json['data'] as Map<String, dynamic>));

DoiDto _$DoiDtoFromJson(Map<String, dynamic> json) => DoiDto(
  id: json['id'] as String,
  attributes: DoiAttributesDto.fromJson(
    json['attributes'] as Map<String, dynamic>,
  ),
);

DoiAttributesDto _$DoiAttributesDtoFromJson(
  Map<String, dynamic> json,
) => DoiAttributesDto(
  doi: json['doi'] as String?,
  url: json['url'] as String?,
  titles:
      (json['titles'] as List<dynamic>?)
          ?.map((e) => DoiTitleDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  publisher: json['publisher'],
  publicationYear: (json['publicationYear'] as num?)?.toInt(),
  creators:
      (json['creators'] as List<dynamic>?)
          ?.map((e) => DoiPersonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  contributors:
      (json['contributors'] as List<dynamic>?)
          ?.map((e) => DoiPersonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  descriptions:
      (json['descriptions'] as List<dynamic>?)
          ?.map((e) => DoiDescriptionDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => DoiSubjectDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  dates:
      (json['dates'] as List<dynamic>?)
          ?.map((e) => DoiDateDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  rightsList:
      (json['rightsList'] as List<dynamic>?)
          ?.map((e) => DoiRightsDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  relatedIdentifiers:
      (json['relatedIdentifiers'] as List<dynamic>?)
          ?.map((e) => RelatedIdentifierDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  types:
      (json['types'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String?),
      ) ??
      const {},
  language: json['language'] as String?,
  version: json['version'] as String?,
  sizes:
      (json['sizes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  formats:
      (json['formats'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  container: json['container'] == null
      ? null
      : DoiContainerDto.fromJson(json['container'] as Map<String, dynamic>),
  state: json['state'] as String?,
  isActive: json['isActive'] as bool?,
  viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
  downloadCount: (json['downloadCount'] as num?)?.toInt() ?? 0,
  citationCount: (json['citationCount'] as num?)?.toInt() ?? 0,
  referenceCount: (json['referenceCount'] as num?)?.toInt() ?? 0,
  created: json['created'] == null
      ? null
      : DateTime.parse(json['created'] as String),
  updated: json['updated'] == null
      ? null
      : DateTime.parse(json['updated'] as String),
);

DoiTitleDto _$DoiTitleDtoFromJson(Map<String, dynamic> json) => DoiTitleDto(
  title: json['title'] as String? ?? '',
  titleType: json['titleType'] as String?,
  lang: json['lang'] as String?,
);

DoiPersonDto _$DoiPersonDtoFromJson(Map<String, dynamic> json) => DoiPersonDto(
  name: json['name'] as String?,
  givenName: json['givenName'] as String?,
  familyName: json['familyName'] as String?,
  affiliation: json['affiliation'] as List<dynamic>? ?? const [],
  contributorType: json['contributorType'] as String?,
);

DoiDescriptionDto _$DoiDescriptionDtoFromJson(Map<String, dynamic> json) =>
    DoiDescriptionDto(
      description: json['description'] as String? ?? '',
      descriptionType: json['descriptionType'] as String?,
    );

DoiSubjectDto _$DoiSubjectDtoFromJson(Map<String, dynamic> json) =>
    DoiSubjectDto(
      subject: json['subject'] as String? ?? '',
      subjectScheme: json['subjectScheme'] as String?,
    );

DoiDateDto _$DoiDateDtoFromJson(Map<String, dynamic> json) => DoiDateDto(
  date: json['date'] as String? ?? '',
  dateType: json['dateType'] as String?,
);

DoiRightsDto _$DoiRightsDtoFromJson(Map<String, dynamic> json) => DoiRightsDto(
  rights: json['rights'] as String? ?? '',
  rightsUri: json['rightsUri'] as String?,
);

RelatedIdentifierDto _$RelatedIdentifierDtoFromJson(
  Map<String, dynamic> json,
) => RelatedIdentifierDto(
  relatedIdentifier: json['relatedIdentifier'] as String? ?? '',
  relatedIdentifierType: json['relatedIdentifierType'] as String?,
  relationType: json['relationType'] as String?,
  resourceTypeGeneral: json['resourceTypeGeneral'] as String?,
);

DoiContainerDto _$DoiContainerDtoFromJson(Map<String, dynamic> json) =>
    DoiContainerDto(
      title: json['title'] as String?,
      type: json['type'] as String?,
      volume: json['volume'] as String?,
      issue: json['issue'] as String?,
    );
