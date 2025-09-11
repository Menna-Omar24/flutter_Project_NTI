import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'Cairo'),
      debugShowCheckedModeBanner: false,
      home: TestView(),
    );
  }
}

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.asset('assets/images/Pizza.jpg'),
            Text(
              'Pizza',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Pizza',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                fontFamily: 'Jockey One',
              ),
            ),
            TextFormField(
              // initialValue: 'Menna',
              //  keyboardType: TextInputType.name,

              style: TextStyle(fontWeight: FontWeight.bold,
                color: Colors.grey
              ),
              // obscureText: true,
              // obscuringCharacter: '*',
              // onTap: () {
              //   print('tapped');
              //   showTimePicker(context: context, initialTime: TimeOfDay.now());
              // },
              // // onChanged: (String value) => print(value),
              // enabled: true,
              // readOnly: true,
              // cursorColor: Colors.grey,
              // validator: (value) => value,
              // onSaved: (value) => value,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person, color: Colors.grey,),
                prefix: Icon(Icons.person),
                suffixIcon: IconButton(onPressed: (){
                  print('tapped');
                }, icon: Icon(Icons.remove_red_eye)),
                suffix: Icon(Icons.remove_red_eye),
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
              //   focusedBorder: OutlineInputBorder(
              //     borderSide: BorderSide(color: Colors.blue),
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   errorBorder: OutlineInputBorder(
              //     borderSide: BorderSide(color: Colors.red),
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   focusedErrorBorder: OutlineInputBorder(
              //     borderSide: BorderSide(color: Colors.red),
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   errorStyle: TextStyle(color: Colors.red),
              //   disabledBorder: OutlineInputBorder(
              //     borderSide: BorderSide(color: Colors.grey),
              //     borderRadius: BorderRadius.circular(10),
              //   ),
                labelText: 'Name',
                hintText: 'Enter your Name',

              ),
            ),
          ],
        ),
      ),
    );
  }
}
