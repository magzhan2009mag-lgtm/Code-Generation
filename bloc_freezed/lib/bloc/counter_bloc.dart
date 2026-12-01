import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_bloc.freezed.dart';
part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc({this.delay = const Duration(milliseconds: 400)})
      : super(const CounterState.initial()) {
    on<CounterIncrement>((event, emit) => _change(emit, 1));
    on<CounterDecrement>((event, emit) => _change(emit, -1));
    on<CounterReset>((event, emit) => emit(const CounterState.loaded(value: 0)));
  }

  static const minValue = 0;
  static const maxValue = 10;

  /// Имитация запроса к серверу.
  final Duration delay;

  /// Текущее значение достаём через pattern matching по sealed-классу.
  int get _value => switch (state) {
        CounterInitial() => 0,
        CounterLoading(:final value) => value,
        CounterLoaded(:final value) => value,
        CounterError(:final value) => value,
      };

  Future<void> _change(Emitter<CounterState> emit, int step) async {
    final current = _value;
    final next = current + step;
    emit(CounterState.loading(value: current));
    await Future<void>.delayed(delay);

    if (next > maxValue || next < minValue) {
      emit(
        CounterState.error(
          value: current,
          message: 'Значение должно быть от $minValue до $maxValue',
        ),
      );
    } else {
      emit(CounterState.loaded(value: next));
    }
  }
}
