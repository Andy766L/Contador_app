import 'package:andrea/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:andrea/features/counter/presentation/widgets/counter_controls_widget.dart';
import 'package:andrea/features/counter/presentation/widgets/counter_label_widget.dart';
import 'package:andrea/features/counter/presentation/widgets/counter_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The main page for the counter feature.
///
/// This widget is responsible for providing the [CounterCubit] to the
/// widget tree so that child widgets can access and interact with it.
class CounterPage extends StatelessWidget {
  /// Creates a [CounterPage].
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider creates and provides an instance of CounterCubit to its children.
    return BlocProvider(
      create: (_) => CounterCubit(),
      // The CounterView contains the actual UI and can be a const widget
      // for performance optimization.
      child: const CounterView(),
    );
  }
}

/// The view layer of the counter page, responsible for the layout.
///
/// It is a stateless widget that builds the UI based on the state from
/// [CounterCubit], which it accesses via the context.
class CounterView extends StatelessWidget {
  /// Creates a [CounterView].
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        // The reset button has been moved to the new controls widget.
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The modular widgets we created earlier.
            CounterValueWidget(),
            CounterLabelWidget(),
          ],
        ),
      ),
      // The new group of buttons is placed in the center.
      floatingActionButton: const CounterControlsWidget(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}