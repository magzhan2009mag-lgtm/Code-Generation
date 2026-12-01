import 'package:freezed_annotation/freezed_annotation.dart';

part 'character.freezed.dart';
part 'character.g.dart';

/// Ответ API: https://rickandmortyapi.com/api/character/?name=rick&page=1
@freezed
abstract class CharacterPage with _$CharacterPage {
  const factory CharacterPage({
    required PageInfo info,
    required List<CharacterItem> results,
  }) = _CharacterPage;

  factory CharacterPage.fromJson(Map<String, dynamic> json) =>
      _$CharacterPageFromJson(json);

  static const empty = CharacterPage(
    info: PageInfo(count: 0, pages: 0),
    results: [],
  );
}

@freezed
abstract class PageInfo with _$PageInfo {
  const factory PageInfo({
    required int count,
    required int pages,
    String? next,
    String? prev,
  }) = _PageInfo;

  factory PageInfo.fromJson(Map<String, dynamic> json) =>
      _$PageInfoFromJson(json);
}

@freezed
abstract class CharacterItem with _$CharacterItem {
  const factory CharacterItem({
    required int id,
    required String name,
    required String status,
    required String species,
    required String gender,
    required String image,
  }) = _CharacterItem;

  factory CharacterItem.fromJson(Map<String, dynamic> json) =>
      _$CharacterItemFromJson(json);
}
