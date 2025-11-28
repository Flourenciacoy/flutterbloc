abstract class Event_calculator{} 

class Event_calculator_add extends Event_calculator{
  final int value;
  Event_calculator_add(this.value);
}

class Event_calculator_subtract extends Event_calculator{
  final int value;
  Event_calculator_subtract(this.value);
}

class Event_calculator_multiply extends Event_calculator{
  final int value;
  Event_calculator_multiply(this.value);
}
