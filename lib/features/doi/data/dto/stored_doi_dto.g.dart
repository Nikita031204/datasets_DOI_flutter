// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_doi_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredDoiDto _$StoredDoiDtoFromJson(Map<String, dynamic> json) => StoredDoiDto(
  id: json['id'] as String,
  attributes: StoredDoiAttributesDto.fromJson(
    json['attributes'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$StoredDoiDtoToJson(StoredDoiDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'attributes': instance.attributes.toJson(),
    };

StoredDoiAttributesDto _$StoredDoiAttributesDtoFromJson(
  Map<String, dynamic> json,
) => StoredDoiAttributesDto(
  doi: json['doi'] as String?,
  url: json['url'] as String?,
  titles:
      (json['titles'] as List<dynamic>?)
          ?.map((e) => StoredDoiTitleDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  publisher: json['publisher'],
  publicationYear: (json['publicationYear'] as num?)?.toInt(),
  creators:
      (json['creators'] as List<dynamic>?)
          ?.map((e) => StoredDoiPersonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  contributors:
      (json['contributors'] as List<dynamic>?)
          ?.map((e) => StoredDoiPersonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  descriptions:
      (json['descriptions'] as List<dynamic>?)
          ?.map(
            (e) => StoredDoiDescriptionDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  subjects:
      (json['subjects'] as List<dynamic>?)
          ?.map((e) => StoredDoiSubjectDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  dates:
      (json['dates'] as List<dynamic>?)
          ?.map((e) => StoredDoiDateDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  rightsList:
      (json['rightsList'] as List<dynamic>?)
          ?.map((e) => StoredDoiRightsDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  relatedIdentifiers:
      (json['relatedIdentifiers'] as List<dynamic>?)
          ?.map(
            (e) =>
                StoredRelatedIdentifierDto.fromJson(e as Map<String, dynamic>),
          )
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
      : StoredDoiContainerDto.fromJson(
          json['container'] as Map<String, dynamic>,
        ),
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

Map<String, dynamic> _$StoredDoiAttributesDtoToJson(
  StoredDoiAttributesDto instance,
) => <String, dynamic>{
  'doi': instance.doi,
  'url': instance.url,
  'titles': instance.titles.map((e) => e.toJson()).toList(),
  'publisher': instance.publisher,
  'publicationYear': instance.publicationYear,
  'creators': instance.creators.map((e) => e.toJson()).toList(),
  'contributors': instance.contributors.map((e) => e.toJson()).toList(),
  'descriptions': instance.descriptions.map((e) => e.toJson()).toList(),
  'subjects': instance.subjects.map((e) => e.toJson()).toList(),
  'dates': instance.dates.map((e) => e.toJson()).toList(),
  'rightsList': instance.rightsList.map((e) => e.toJson()).toList(),
  'relatedIdentifiers': instance.relatedIdentifiers
      .map((e) => e.toJson())
      .toList(),
  'types': instance.types,
  'language': instance.language,
  'version': instance.version,
  'sizes': instance.sizes,
  'formats': instance.formats,
  'container': instance.container?.toJson(),
  'state': instance.state,
  'isActive': instance.isActive,
  'viewCount': instance.viewCount,
  'downloadCount': instance.downloadCount,
  'citationCount': instance.citationCount,
  'referenceCount': instance.referenceCount,
  'created': instance.created?.toIso8601String(),
  'updated': instance.updated?.toIso8601String(),
};

StoredDoiTitleDto _$StoredDoiTitleDtoFromJson(Map<String, dynamic> json) =>
    StoredDoiTitleDto(
      title: json['title'] as String? ?? '',
      titleType: json['titleType'] as String?,
      lang: json['lang'] as String?,
    );

Map<String, dynamic> _$StoredDoiTitleDtoToJson(StoredDoiTitleDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'titleType': instance.titleType,
      'lang': instance.lang,
    };

StoredDoiPersonDto _$StoredDoiPersonDtoFromJson(Map<String, dynamic> json) =>
    StoredDoiPersonDto(
      name: json['name'] as String?,
      givenName: json['givenName'] as String?,
      familyName: json['familyName'] as String?,
      affiliation: json['affiliation'] as List<dynamic>? ?? const [],
      contributorType: json['contributorType'] as String?,
    );

Map<String, dynamic> _$StoredDoiPersonDtoToJson(StoredDoiPersonDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'givenName': instance.givenName,
      'familyName': instance.familyName,
      'affiliation': instance.affiliation,
      'contributorType': instance.contributorType,
    };

StoredDoiDescriptionDto _$StoredDoiDescriptionDtoFromJson(
  Map<String, dynamic> json,
) => StoredDoiDescriptionDto(
  description: json['description'] as String? ?? '',
  descriptionType: json['descriptionType'] as String?,
);

Map<String, dynamic> _$StoredDoiDescriptionDtoToJson(
  StoredDoiDescriptionDto instance,
) => <String, dynamic>{
  'description': instance.description,
  'descriptionType': instance.descriptionType,
};

StoredDoiSubjectDto _$StoredDoiSubjectDtoFromJson(Map<String, dynamic> json) =>
    StoredDoiSubjectDto(
      subject: json['subject'] as String? ?? '',
      subjectScheme: json['subjectScheme'] as String?,
    );

Map<String, dynamic> _$StoredDoiSubjectDtoToJson(
  StoredDoiSubjectDto instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'subjectScheme': instance.subjectScheme,
};

StoredDoiDateDto _$StoredDoiDateDtoFromJson(Map<String, dynamic> json) =>
    StoredDoiDateDto(
      date: json['date'] as String? ?? '',
      dateType: json['dateType'] as String?,
    );

Map<String, dynamic> _$StoredDoiDateDtoToJson(StoredDoiDateDto instance) =>
    <String, dynamic>{'date': instance.date, 'dateType': instance.dateType};

StoredDoiRightsDto _$StoredDoiRightsDtoFromJson(Map<String, dynamic> json) =>
    StoredDoiRightsDto(
      rights: json['rights'] as String? ?? '',
      rightsUri: json['rightsUri'] as String?,
    );

Map<String, dynamic> _$StoredDoiRightsDtoToJson(StoredDoiRightsDto instance) =>
    <String, dynamic>{
      'rights': instance.rights,
      'rightsUri': instance.rightsUri,
    };

StoredRelatedIdentifierDto _$StoredRelatedIdentifierDtoFromJson(
  Map<String, dynamic> json,
) => StoredRelatedIdentifierDto(
  relatedIdentifier: json['relatedIdentifier'] as String? ?? '',
  relatedIdentifierType: json['relatedIdentifierType'] as String?,
  relationType: json['relationType'] as String?,
  resourceTypeGeneral: json['resourceTypeGeneral'] as String?,
);

Map<String, dynamic> _$StoredRelatedIdentifierDtoToJson(
  StoredRelatedIdentifierDto instance,
) => <String, dynamic>{
  'relatedIdentifier': instance.relatedIdentifier,
  'relatedIdentifierType': instance.relatedIdentifierType,
  'relationType': instance.relationType,
  'resourceTypeGeneral': instance.resourceTypeGeneral,
};

StoredDoiContainerDto _$StoredDoiContainerDtoFromJson(
  Map<String, dynamic> json,
) => StoredDoiContainerDto(
  title: json['title'] as String?,
  type: json['type'] as String?,
  volume: json['volume'] as String?,
  issue: json['issue'] as String?,
);

Map<String, dynamic> _$StoredDoiContainerDtoToJson(
  StoredDoiContainerDto instance,
) => <String, dynamic>{
  'title': instance.title,
  'type': instance.type,
  'volume': instance.volume,
  'issue': instance.issue,
};
