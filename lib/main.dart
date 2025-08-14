import 'package:flutter/material.dart';
import 'package:head_tail/handgesture.dart';
void main()
{
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 136, 78, 59),
          title: 
          Center(
            child: Text("Head Tail",
            style: TextStyle(
              color: Colors.white,
            )
            ),
          ),
        ),
        backgroundColor: Colors.amberAccent,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors:
              [ Colors.amber, Colors.amberAccent]
              ),
          ),
          child: Center(
            child: handgesture(),),
        )
      )
    )
  );
}