import 'package:andrea/core/theme/text_styles.dart';
import 'package:andrea/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A widget that displays the current value of the counter.
///
/// It listens to the [CounterCubit] and rebuilds with the new count
/// whenever the state changes.
class CounterValueWidget extends StatelessWidget {
  /// Creates a [CounterValueWidget].
  const CounterValueWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Using a BlocBuilder to listen to state changes from CounterCubit.
    return BlocBuilder<CounterCubit, int>(
      builder: (context, count) {
        // Applies the custom text style we defined earlier.
        return Text(
          '$count',
          style: AppTextStyles.counterNumber,
        );
      },
    );
  }
}
