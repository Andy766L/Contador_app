import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the state of the counter as a simple integer.
///
/// A [Cubit] is a simple state manager that is part of the `flutter_bloc`
/// package. It is ideal for managing simple states without the need for
/// explicit event classes, reducing boilerplate code compared to a full BLoC.
class CounterCubit extends Cubit<int> {
  /// Creates a new [CounterCubit] instance and initializes the state to 0.
  /// The initial state is passed to the `super` constructor.
  CounterCubit() : super(0);

  /// Increments the current counter value by 1.
  ///
  /// This method calls `emit` with the new state (`state + 1`).
  /// Any UI widget listening to this cubit will automatically rebuild
  /// with the new value.
  void increment() => emit(state + 1);

  /// Decrements the current counter value by 1.
  ///
  /// The state is only updated if the current value is greater than 0 to
  /// prevent negative values.
  void decrement() {
    if (state > 0) {
      emit(state - 1);
    }
  }

  /// Resets the counter value to 0.
  ///
  /// This method emits a state of `0`, effectively resetting the counter.
  void reset() => emit(0);
}
