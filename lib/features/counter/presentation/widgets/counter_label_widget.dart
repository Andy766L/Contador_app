import 'package:andrea/core/theme/text_styles.dart';
import 'package:andrea/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A widget that displays a label ("click..." or "clicks...") based on the
/// counter's value.
///
/// It listens to the [CounterCubit] and rebuilds with the appropriate label
/// whenever the state changes.
class CounterLabelWidget extends StatelessWidget {
  /// Creates a [CounterLabelWidget].
  const CounterLabelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterCubit, int>(
      builder: (context, count) {
        // Determines the correct label based on the count.
        final label = (count == 1) ? 'click...' : 'clicks...';

        // Applies the custom text style.
        return Text(
          label,
          style: AppTextStyles.counterLabel,
        );
      },
    );
  }
}
