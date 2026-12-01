import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../data/models/character.dart';
import '../data/repositories/character_repo.dart';

part 'character_bloc.freezed.dart';
part 'character_bloc.g.dart';
part 'character_event.dart';
part 'character_state.dart';

/// HydratedBloc сохраняет последнее состояние на диск и восстанавливает его
/// при следующем запуске приложения.
class CharacterBloc extends HydratedBloc<CharacterEvent, CharacterState> {
  CharacterBloc({required CharacterRepo characterRepo})
      : _characterRepo = characterRepo,
        super(const CharacterState.loading()) {
    on<CharacterFetch>(_onFetch);
  }

  final CharacterRepo _characterRepo;

  Future<void> _onFetch(CharacterFetch event, Emitter<CharacterState> emit) async {
    emit(const CharacterState.loading());
    try {
      final page = await _characterRepo.getCharacters(
        page: event.page,
        name: event.name,
      );
      emit(
        CharacterState.loaded(
          characterPage: page,
          query: event.name,
          page: event.page,
        ),
      );
    } catch (_) {
      emit(CharacterState.error(query: event.name, page: event.page));
    }
  }

  @override
  CharacterState? fromJson(Map<String, dynamic> json) {
    try {
      return CharacterState.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(CharacterState state) => switch (state) {
        // Сохраняем только успешный результат.
        CharacterLoaded() => state.toJson(),
        _ => null,
      };
}
