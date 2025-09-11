import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purple,
          leading: Icon(Icons.arrow_back_ios_new),
          title: Text('Udemy'),
          centerTitle: true,
          actions: [Icon(Icons.person)],
        ),
        body: Center(child: Text('Hello Udemy')),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
      ),
    ),
  );
}
