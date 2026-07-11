import 'package:change_app_theme_application/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(counter: 0));

  void increament() {
    emit(CounterState(counter: state.counter + 1));
  }

  void decreament() {
    emit(CounterState(counter: state.counter - 1));
  }

  void reset() {
    emit(CounterState(counter: 0));
  }
}
