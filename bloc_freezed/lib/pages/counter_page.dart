import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CounterBloc>();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('BLoC + Freezed')),
      body: BlocConsumer<CounterBloc, CounterState>(
        listenWhen: (_, current) => current is CounterError,
        listener: (context, state) {
          if (state case CounterError(:final message)) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(message)));
          }
        },
        builder: (context, state) => Center(
          // Pattern matching: компилятор проверит, что разобраны все варианты.
          child: switch (state) {
            CounterInitial() => Text(
                'Нажми + чтобы начать',
                style: textTheme.titleLarge,
              ),
            CounterLoading(:final value) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$value', style: textTheme.displayLarge),
                  const SizedBox(height: 16),
                  const CircularProgressIndicator(),
                ],
              ),
            CounterLoaded(:final value) =>
              Text('$value', style: textTheme.displayLarge),
            CounterError(:final value) => Text(
                '$value',
                style: textTheme.displayLarge?.copyWith(color: Colors.red),
              ),
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'inc',
            onPressed: () => bloc.add(const CounterEvent.increment()),
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'dec',
            onPressed: () => bloc.add(const CounterEvent.decrement()),
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'reset',
            onPressed: () => bloc.add(const CounterEvent.reset()),
            child: const Icon(Icons.restart_alt),
          ),
        ],
      ),
    );
  }
}
