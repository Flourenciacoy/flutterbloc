import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:app2/event/Event_multiply.dart'; 
import 'package:app2/state/State_multiply.dart'; 

class Bloc_multiply extends Bloc<Event_multiply, State_multiply>{ 
  int number = 1; 
  Bloc_multiply():super(State_multiply_initial()){ 
    on<Event_multiply_kaliNumber>(onKaliNumber); 
  } 

void onKaliNumber(Event_multiply_kaliNumber event, 
Emitter<State_multiply> emit){ 
  number = number * event.value; 
  emit(State_multiply_update(number)); 
  }
}
