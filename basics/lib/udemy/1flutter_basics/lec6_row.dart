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
        body: Row(
          mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment ===> default is start
          // crossAxisAlignment ===> default is center
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DefaultContainer(height: 200),
            DefaultContainer(height: 100),
            DefaultContainer(height: 100,),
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
  final double height;
  const DefaultContainer({super.key, required this.height, });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      width: 100,
      height: height,
      child: Center(
        child: Text(
          'Hello',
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
