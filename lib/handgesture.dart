// ignore: file_names
import 'package:flutter/material.dart';
import 'dart:math';
import 'countrun.dart';
// ignore: camel_case_types
class handgesture extends StatefulWidget{
  const handgesture({super.key});

  @override
  State<StatefulWidget> createState() {
    return hand_gesture_state();
  }

}

// ignore: camel_case_types
class hand_gesture_state extends State<handgesture>{
  var activeHandImg = 'assets/images/hand-1.png';
  Countrun counter=Countrun();
  int lastRoll = 0;

  void shake(){
    var handshake = Random().nextInt(6)+1;

    setState(() {
      activeHandImg= 'assets/images/hand-$handshake.png';
      lastRoll=handshake;
      counter.add(handshake);
    });
  }

    void resetCounter() {
    setState(() {
      counter.reset();
      lastRoll = 0;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 81, 49, 38),
          borderRadius: BorderRadius.circular(12),
          ),
          child: Text('Target - ${counter.getTarget()}',
          style: const TextStyle(
            fontSize: 22, 
            fontWeight: FontWeight.bold,
            color: Colors.white,
            ),
            ),
        ),

        Image.asset(
          activeHandImg,
          width: 200,
          ),
          SizedBox(height: 1,),
          ElevatedButton(onPressed: shake, 
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 81, 49, 38),
            foregroundColor: Colors.white,
            textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28,
            )
          ),
          child: Text('Maaaaro')
          ),
          const SizedBox(height: 20),
        Text(
          'Last Roll: $lastRoll',
          style: const TextStyle(fontSize: 18),
        ),
        Text(
          'Total Run: ${counter.getTotal()}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: resetCounter,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white),
          child: const Text('Reset'),
        ),
      ],
    );
  }
}