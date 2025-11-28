import 'package:app2/bloc/Bloc_calculator.dart';
import 'package:app2/state/State_calculator.dart';
import 'package:flutter/material.dart'; 
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:app2/event/Event_calculator.dart'; 

class PagesMultiply extends StatefulWidget { 
  const PagesMultiply({super.key}); 
      
@override 
State<PagesMultiply> createState() => _PagesMultiplyState(); 
} 

class _PagesMultiplyState extends State<PagesMultiply> { 
  final TextEditingController _controller = TextEditingController(text: '2');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override 
  Widget build(BuildContext context) { 
      return BlocBuilder<Bloc_calculator, State_calculator>(
        builder: (context, state) {
          final int currentNumber = () {
            try {
              final n = (state as dynamic).number;
              if (n is int) return n;
            } catch (_) {}
            return 0;
          }();
          return _pagesMultiplyBody(context, currentNumber);
        },
      );
    }

Widget _pagesMultiplyBody(BuildContext context, int number){ 
  return Scaffold( 
    appBar: AppBar( 
      title: Text("Halaman Multiply"), 
      ),
body: Center( 
  child: Column( 
    mainAxisAlignment: MainAxisAlignment.center, 
    crossAxisAlignment: CrossAxisAlignment.center, 
    children: [ 
      Text(number.toString(), style: TextStyle(fontSize: 48, color: Colors.pink)), 
      SizedBox(height: 20),
      SizedBox(
        width: 200,
        child: TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            labelText: 'Masukkan pengali',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      SizedBox(height: 20),
      ElevatedButton(onPressed: (){ 
        final value = int.tryParse(_controller.text) ?? 2;
        context.read<Bloc_calculator>().add(Event_calculator_multiply(value)); 
        }, 
      child: Text("Kali"), 
      ),
      SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
            child: Text("Ke Halaman Tambah"),
          ),
          SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/decrement');
            },
            child: Text("Ke Halaman Kurang"),
          ),
        ],
      ),
      ], 
      ), 
      ), 
      ); 
}
}
