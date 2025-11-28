//import 'dart:math'; 
import 'package:app2/bloc/Bloc_increment';
import 'package:app2/state/State_increment.dart';
import 'package:flutter/material.dart'; 
import 'package:flutter_bloc/flutter_bloc.dart'; 
import 'package:app2/event/Event_increment.dart'; 

class PagesIncrement extends StatefulWidget { 
  const PagesIncrement({super.key}); 
      
@override 
State<PagesIncrement> createState() => _PagesIncrementState(); 
} 

class _PagesIncrementState extends State<PagesIncrement> { 
  final TextEditingController _controller = TextEditingController(text: '1');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override 
  Widget build(BuildContext context) { 
      return BlocBuilder<Bloc_increment, State_increment>(
        builder: (context, state) {
          final int currentNumber = () {
            try {
              final n = (state as dynamic).number;
              if (n is int) return n;
            } catch (_) {}
            return 0;
          }();
          return _pagesIncrementBody(context, currentNumber);
        },
      );
    }

Widget _pagesIncrementBody(BuildContext context, int number){ 
  return Scaffold( 
    appBar: AppBar( 
      title: Text("Halaman Increment"), 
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
            labelText: 'Masukkan nilai',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      SizedBox(height: 20),
      ElevatedButton(onPressed: (){ 
        final value = int.tryParse(_controller.text) ?? 1;
        context.read<Bloc_increment>().add(Event_increment_tambahNumber(value)); 
        }, 
      child: Text("Tambah"), 
      ),
      SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/decrement');
            },
            child: Text("Ke Halaman Kurang"),
          ),
          SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/multiply');
            },
            child: Text("Ke Halaman Kali"),
          ),
        ],
      ),
      ], 
      ), 
      ), 
      ); 
}
}