import 'package:flutter/material.dart';

void main() {
  runApp(Birthday());
}

class Birthday extends StatelessWidget {
  const Birthday({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BirthdayCard(),
      theme: ThemeData(fontFamily: 'Montserrat'),
    );
  }
}

class BirthdayCard extends StatelessWidget {
  const BirthdayCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox.expand(
            // shadow image bottom
            child: Image.asset(
              'assets/images/store.png',
              fit: BoxFit.cover,
              // color: Colors.black.withAlpha(100),
              // colorBlendMode: BlendMode.darken,
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(0, 0, 0, 0),
                  Color.fromRGBO(0, 0, 0, 0.63),
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  'You want\n Authentic, here\n you go! ',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Find it here, buy it now!',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24),
                CustomElevatedButton(
                  text: 'Login',
                  colorText: Colors.white,
                  bgColor: Color(0xffF83758),
                ),
                SizedBox(height: 15),
                CustomElevatedButton(
                  text: 'Register',
                  colorText: Color(0xffF83758),
                  bgColor: Colors.white,
                ),
                SizedBox(height: 34),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final Color colorText;
  final Color bgColor;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.colorText,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: 279,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: colorText,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        ),
        onPressed: () {},
        child: Text(
          text,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
        ),
      ),
    );
  }
}
