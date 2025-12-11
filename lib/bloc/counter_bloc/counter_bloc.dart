import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/bloc/counter_bloc/counter_event.dart';
import 'package:flutter_bloc_practice/bloc/counter_bloc/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    on<CounterIncrement>((event, emit) {
      emit(CounterState(state.counter + 1));
    });

    on<CounterDecrement>(
      (event, emit) => emit(CounterState(state.counter - 1)),
    );
  }
}
