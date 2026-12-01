part of 'character_bloc.dart';

@freezed
sealed class CharacterState with _$CharacterState {
  const factory CharacterState.loading() = CharacterLoading;

  const factory CharacterState.loaded({
    required CharacterPage characterPage,
    required String query,
    required int page,
  }) = CharacterLoaded;

  const factory CharacterState.error({
    required String query,
    required int page,
  }) = CharacterError;

  factory CharacterState.fromJson(Map<String, dynamic> json) =>
      _$CharacterStateFromJson(json);
}
