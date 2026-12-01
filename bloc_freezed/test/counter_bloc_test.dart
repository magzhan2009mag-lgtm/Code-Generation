import 'package:bloc_freezed/bloc/counter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('increment: loading(0) -> loaded(1)', () async {
    final bloc = CounterBloc(delay: Duration.zero);
    final result = expectLater(
      bloc.stream,
      emitsInOrder(const [
        CounterState.loading(value: 0),
        CounterState.loaded(value: 1),
      ]),
    );
    bloc.add(const CounterEvent.increment());
    await result;
    await bloc.close();
  });

  test('decrement ниже нуля -> error', () async {
    final bloc = CounterBloc(delay: Duration.zero);
    final result = expectLater(
      bloc.stream,
      emitsInOrder([
        const CounterState.loading(value: 0),
        isA<CounterError>(),
      ]),
    );
    bloc.add(const CounterEvent.decrement());
    await result;
    await bloc.close();
  });
}
