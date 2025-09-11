import 'package:flutter/material.dart';

void main() {
  runApp(Udemy());
}

class Udemy extends StatelessWidget {
  const Udemy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purple,
          leading: Icon(Icons.arrow_back_ios_new, color: Colors.white),
          title: Text('Udemy', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.person, color: Colors.white),
            ),
          ],
        ),
        body: Column(
          // mainAxisAlignment ===> default is start
          // crossAxisAlignment ===> default is center
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DefaultContainer(width: 300),
            DefaultContainer(width: 200),
            DefaultContainer(width: 200,),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class DefaultContainer extends StatelessWidget {
  final double width;
  const DefaultContainer({super.key, required this.width, });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      width: width,
      height: 100,
      child: Center(
        child: Text(
          'Hello Udemy',
          style: TextStyle(
            backgroundColor: Colors.grey,
            color: Colors.purple,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
    );
  }
}
