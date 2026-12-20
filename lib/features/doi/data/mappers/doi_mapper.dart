import '../../domain/doi_record.dart';
import '../dto/doi_dto.dart';

extension DoiDtoMapper on DoiDto {
  DoiRecord toModel() {
    final attrs = attributes;
    final publisher = switch (attrs.publisher) {
      final String value => value,
      final Map value => value['name']?.toString(),
      _ => null,
    };
    return DoiRecord(
      doi: attrs.doi ?? id,
      url: attrs.url,
      titles: List.unmodifiable(
        attrs.titles.map(
          (title) => DoiTitle(
            title: title.title,
            titleType: title.titleType,
            lang: title.lang,
          ),
        ),
      ),
      publisher: publisher,
      publicationYear: attrs.publicationYear,
      creators: List.unmodifiable(attrs.creators.map(_person)),
      contributors: List.unmodifiable(attrs.contributors.map(_person)),
      descriptions: List.unmodifiable(
        attrs.descriptions.map(
          (item) => DoiDescription(
            description: item.description,
            descriptionType: item.descriptionType,
          ),
        ),
      ),
      subjects: List.unmodifiable(
        attrs.subjects.map(
          (item) =>
              DoiSubject(subject: item.subject, scheme: item.subjectScheme),
        ),
      ),
      dates: List.unmodifiable(
        attrs.dates.map(
          (item) => DoiDate(date: item.date, dateType: item.dateType),
        ),
      ),
      rightsList: List.unmodifiable(
        attrs.rightsList.map(
          (item) => DoiRights(rights: item.rights, rightsUri: item.rightsUri),
        ),
      ),
      relatedIdentifiers: List.unmodifiable(
        attrs.relatedIdentifiers.map(
          (item) => RelatedIdentifier(
            relatedIdentifier: item.relatedIdentifier,
            relatedIdentifierType: item.relatedIdentifierType,
            relationType: item.relationType,
            resourceTypeGeneral: item.resourceTypeGeneral,
          ),
        ),
      ),
      resourceTypeGeneral: attrs.types['resourceTypeGeneral'],
      resourceType: attrs.types['resourceType'],
      citationFormats: Map.unmodifiable({
        for (final entry in attrs.types.entries)
          if (entry.key != 'resourceTypeGeneral' && entry.key != 'resourceType')
            entry.key: entry.value ?? '',
      }),
      language: attrs.language,
      version: attrs.version,
      sizes: List.unmodifiable(attrs.sizes),
      formats: List.unmodifiable(attrs.formats),
      container: attrs.container == null
          ? null
          : DoiContainer(
              title: attrs.container!.title,
              type: attrs.container!.type,
              volume: attrs.container!.volume,
              issue: attrs.container!.issue,
            ),
      state: attrs.state,
      isActive: attrs.isActive,
      viewCount: attrs.viewCount,
      downloadCount: attrs.downloadCount,
      citationCount: attrs.citationCount,
      referenceCount: attrs.referenceCount,
      created: attrs.created,
      updated: attrs.updated,
    );
  }
}

DoiPerson _person(DoiPersonDto person) {
  final affiliations = person.affiliation
      .map(
        (item) => switch (item) {
          final String name => name,
          final Map value => value['name']?.toString(),
          _ => null,
        },
      )
      .nonNulls
      .where((name) => name.isNotEmpty)
      .toList();
  return DoiPerson(
    name:
        person.name ?? [person.familyName, person.givenName].nonNulls.join(' '),
    affiliation: affiliations.isEmpty ? null : affiliations.join(', '),
    contributorType: person.contributorType,
  );
}
