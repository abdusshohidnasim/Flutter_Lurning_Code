import 'package:bloc/bloc.dart';

import 'Event.dart';
import 'State.dart';


class CounterBloc extends Bloc <CounterEvent,CounteSate>{
  CounterBloc():super(CounteSate(countervalu: 0)){

    on<Increment>((event,emit){
      emit(CounteSate(countervalu: state.countervalu+1));
    });

    on<Decrement>((event,emit){
      emit(CounteSate(countervalu: state.countervalu-1));
    });

  }

}