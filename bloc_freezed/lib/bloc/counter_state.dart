part of 'counter_bloc.dart';

/// Union-тип: состояние может быть только одним из четырёх вариантов.
@freezed
sealed class CounterState with _$CounterState {
  const factory CounterState.initial() = CounterInitial;
  const factory CounterState.loading({required int value}) = CounterLoading;
  const factory CounterState.loaded({required int value}) = CounterLoaded;
  const factory CounterState.error({required int value, required String message}) =
      CounterError;
}
