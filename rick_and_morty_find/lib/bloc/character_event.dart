part of 'character_bloc.dart';

@freezed
sealed class CharacterEvent with _$CharacterEvent {
  const factory CharacterEvent.fetch({
    required String name,
    required int page,
  }) = CharacterFetch;
}
