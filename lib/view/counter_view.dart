import 'package:api_test_statemanagement/controller/counter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterView extends StatefulWidget {
  const CounterView({super.key});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {


  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterController>(context,listen: false);
    print('Builds');
    return Scaffold(
      appBar: AppBar(title: Text('Counter Page'),),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         Consumer<CounterController>(builder: (context, value, child) {
          print('build counter widget');
          return  Text('${value.counter}',style: TextStyle(fontSize: 24),);}),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
            TextButton(onPressed: (){
              counter.increment();
            
            }, child: Text('Icre')),
            TextButton(onPressed: (){
              counter.decrement();

            }, child: Text('decr')),
            TextButton(onPressed: (){
              counter.reset();
                
            }, child: Text('Reset')),
          ],)
        ],
      ),
    );
  }
}