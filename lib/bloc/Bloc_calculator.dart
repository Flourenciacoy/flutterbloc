import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:app2/event/Event_calculator.dart'; 
import 'package:app2/state/State_calculator.dart'; 

class Bloc_calculator extends Bloc<Event_calculator, State_calculator>{ 
  int number = 0; 
  
  Bloc_calculator():super(State_calculator_initial()){ 
    on<Event_calculator_add>(onAdd); 
    on<Event_calculator_subtract>(onSubtract); 
    on<Event_calculator_multiply>(onMultiply); 
  } 

  void onAdd(Event_calculator_add event, Emitter<State_calculator> emit){ 
    number += event.value; 
    emit(State_calculator_update(number)); 
  }

  void onSubtract(Event_calculator_subtract event, Emitter<State_calculator> emit){ 
    number -= event.value; 
    emit(State_calculator_update(number)); 
  }

  void onMultiply(Event_calculator_multiply event, Emitter<State_calculator> emit){ 
    number *= event.value; 
    emit(State_calculator_update(number)); 
  }
}
