import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:app2/event/Event_decrement.dart'; 
import 'package:app2/state/State_decrement.dart'; 

class Bloc_decrement extends Bloc<Event_decrement, State_decrement>{ 
  int number = 0; 
  Bloc_decrement():super(State_decrement_initial()){ 
    on<Event_decrement_kurangNumber>(onKurangNumber); 
  } 

void onKurangNumber(Event_decrement_kurangNumber event, 
Emitter<State_decrement> emit){ 
  number -= event.value; 
  emit(State_decrement_update(number)); 
  }
}
