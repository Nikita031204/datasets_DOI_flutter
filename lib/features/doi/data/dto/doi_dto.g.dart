// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doi_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DoiListDto _$DoiListDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiListDto', json, ($checkedConvert) {
      final val = DoiListDto(
        data: $checkedConvert(
          'data',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => DoiDto.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const [],
        ),
      );
      return val;
    });

DoiResponseDto _$DoiResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiResponseDto', json, ($checkedConvert) {
      final val = DoiResponseDto(
        data: $checkedConvert(
          'data',
          (v) => DoiDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

DoiDto _$DoiDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiDto', json, ($checkedConvert) {
      final val = DoiDto(
        id: $checkedConvert('id', (v) => v as String),
        attributes: $checkedConvert(
          'attributes',
          (v) => DoiAttributesDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

DoiAttributesDto _$DoiAttributesDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DoiAttributesDto', json, ($checkedConvert) {
  final val = DoiAttributesDto(
    doi: $checkedConvert('doi', (v) => v as String?),
    url: $checkedConvert('url', (v) => v as String?),
    titles: $checkedConvert(
      'titles',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiTitleDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    publisher: $checkedConvert('publisher', (v) => v),
    publicationYear: $checkedConvert(
      'publicationYear',
      (v) => (v as num?)?.toInt(),
    ),
    creators: $checkedConvert(
      'creators',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiPersonDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    contributors: $checkedConvert(
      'contributors',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiPersonDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    descriptions: $checkedConvert(
      'descriptions',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => DoiDescriptionDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
    subjects: $checkedConvert(
      'subjects',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiSubjectDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    dates: $checkedConvert(
      'dates',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiDateDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    rightsList: $checkedConvert(
      'rightsList',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DoiRightsDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    relatedIdentifiers: $checkedConvert(
      'relatedIdentifiers',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => RelatedIdentifierDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
    types: $checkedConvert(
      'types',
      (v) =>
          (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String?),
          ) ??
          const {},
    ),
    language: $checkedConvert('language', (v) => v as String?),
    version: $checkedConvert('version', (v) => v as String?),
    sizes: $checkedConvert(
      'sizes',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    formats: $checkedConvert(
      'formats',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    container: $checkedConvert(
      'container',
      (v) => v == null
          ? null
          : DoiContainerDto.fromJson(v as Map<String, dynamic>),
    ),
    state: $checkedConvert('state', (v) => v as String?),
    isActive: $checkedConvert('isActive', (v) => v as bool?),
    viewCount: $checkedConvert('viewCount', (v) => (v as num?)?.toInt() ?? 0),
    downloadCount: $checkedConvert(
      'downloadCount',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    citationCount: $checkedConvert(
      'citationCount',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    referenceCount: $checkedConvert(
      'referenceCount',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    created: $checkedConvert(
      'created',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    updated: $checkedConvert(
      'updated',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

DoiTitleDto _$DoiTitleDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiTitleDto', json, ($checkedConvert) {
      final val = DoiTitleDto(
        title: $checkedConvert('title', (v) => v as String? ?? ''),
        titleType: $checkedConvert('titleType', (v) => v as String?),
        lang: $checkedConvert('lang', (v) => v as String?),
      );
      return val;
    });

DoiPersonDto _$DoiPersonDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiPersonDto', json, ($checkedConvert) {
      final val = DoiPersonDto(
        name: $checkedConvert('name', (v) => v as String?),
        givenName: $checkedConvert('givenName', (v) => v as String?),
        familyName: $checkedConvert('familyName', (v) => v as String?),
        affiliation: $checkedConvert(
          'affiliation',
          (v) => v as List<dynamic>? ?? const [],
        ),
        contributorType: $checkedConvert(
          'contributorType',
          (v) => v as String?,
        ),
      );
      return val;
    });

DoiDescriptionDto _$DoiDescriptionDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiDescriptionDto', json, ($checkedConvert) {
      final val = DoiDescriptionDto(
        description: $checkedConvert('description', (v) => v as String? ?? ''),
        descriptionType: $checkedConvert(
          'descriptionType',
          (v) => v as String?,
        ),
      );
      return val;
    });

DoiSubjectDto _$DoiSubjectDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiSubjectDto', json, ($checkedConvert) {
      final val = DoiSubjectDto(
        subject: $checkedConvert('subject', (v) => v as String? ?? ''),
        subjectScheme: $checkedConvert('subjectScheme', (v) => v as String?),
      );
      return val;
    });

DoiDateDto _$DoiDateDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiDateDto', json, ($checkedConvert) {
      final val = DoiDateDto(
        date: $checkedConvert('date', (v) => v as String? ?? ''),
        dateType: $checkedConvert('dateType', (v) => v as String?),
      );
      return val;
    });

DoiRightsDto _$DoiRightsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiRightsDto', json, ($checkedConvert) {
      final val = DoiRightsDto(
        rights: $checkedConvert('rights', (v) => v as String? ?? ''),
        rightsUri: $checkedConvert('rightsUri', (v) => v as String?),
      );
      return val;
    });

RelatedIdentifierDto _$RelatedIdentifierDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RelatedIdentifierDto', json, ($checkedConvert) {
  final val = RelatedIdentifierDto(
    relatedIdentifier: $checkedConvert(
      'relatedIdentifier',
      (v) => v as String? ?? '',
    ),
    relatedIdentifierType: $checkedConvert(
      'relatedIdentifierType',
      (v) => v as String?,
    ),
    relationType: $checkedConvert('relationType', (v) => v as String?),
    resourceTypeGeneral: $checkedConvert(
      'resourceTypeGeneral',
      (v) => v as String?,
    ),
  );
  return val;
});

DoiContainerDto _$DoiContainerDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DoiContainerDto', json, ($checkedConvert) {
      final val = DoiContainerDto(
        title: $checkedConvert('title', (v) => v as String?),
        type: $checkedConvert('type', (v) => v as String?),
        volume: $checkedConvert('volume', (v) => v as String?),
        issue: $checkedConvert('issue', (v) => v as String?),
      );
      return val;
    });
