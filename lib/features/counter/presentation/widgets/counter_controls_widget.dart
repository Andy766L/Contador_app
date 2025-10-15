import 'package:andrea/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A widget that contains the primary controls for the counter feature.
///
/// It includes buttons for decrementing, resetting, and incrementing the counter.
class CounterControlsWidget extends StatelessWidget {
  /// Creates a [CounterControlsWidget].
  const CounterControlsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the state of the CounterCubit. This widget will rebuild when the state changes.
    final count = context.watch<CounterCubit>().state;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Decrement Button
        FloatingActionButton(
          heroTag: 'decrement',
          // Set onPressed to null to disable the button when count is 0.
          onPressed: count == 0 ? null : () => context.read<CounterCubit>().decrement(),
          // Change background color when disabled for better visual feedback.
          backgroundColor: count == 0 ? Colors.grey : Theme.of(context).colorScheme.primary,
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 16),
        // Reset Button
        FloatingActionButton(
          heroTag: 'reset',
          onPressed: count == 0 ? null : () => context.read<CounterCubit>().reset(),
          backgroundColor: count == 0 ? Colors.grey : Theme.of(context).colorScheme.primary,
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 16),
        // Increment Button (always enabled)
        FloatingActionButton(
          heroTag: 'increment',
          onPressed: () => context.read<CounterCubit>().increment(),
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}