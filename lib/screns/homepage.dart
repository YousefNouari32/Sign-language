import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';
import 'package:lottie/lottie.dart';

class homepagee extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<homepagee> {
  @override
  void initState() {
    super.initState();
    // الانتقال إلى الصفحة الثانية بعد 3 ثوانٍ من فتح الصفحة الأولى
    Future.delayed(Duration(seconds: 7), () {
      Navigator.pushReplacement(
                           context,
                         MaterialPageRoute(builder: (context) => rootpage()),
                      );
    });
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          padding: EdgeInsets.all(60),
          color: const Color.fromARGB(255, 9, 58, 99),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset('images/Animation1.json'),
                Text(
                  "جسر الإشارة ",
                  style: TextStyle(color: Colors.white, fontSize: 30),
                  textAlign: TextAlign.center,
                ),
                Lottie.asset('images/Animation.json'),
                  
              ])),
    );
  }
}
