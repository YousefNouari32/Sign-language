import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/ajoute.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_signelongage/screns/categori.dart';

class rootpage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<rootpage> {
  @override
  void initState() {
    super.initState();
  }

  final _auth = FirebaseAuth.instance;
  late String email;
  late String password;
  late String username;
  bool imgee = false;
  void cherche() {
    setState(() {
      imgee = !imgee;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 9, 58, 99),
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 100,
                ),
                Container(
                  color: const Color.fromARGB(255, 9, 58, 99),
                  child: Text(
                    "مرحبا بك",
                    style: TextStyle(
                      fontSize: 35,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Image.asset(
                  "images/profile.png",
                  height: 160,
                  width: 160,
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                    child: Text(
                  "يمكنك تسجيل الدخول إلى حسابك",
                  style: TextStyle(
                      color: const Color.fromARGB(255, 235, 201, 14),
                      fontSize: 20),
                  textAlign: TextAlign.center,
                )),
                SizedBox(
                  height: 15,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 219, 228, 235),
                      borderRadius: BorderRadius.circular(12)),
                  child: TextField(
                    onChanged: (value) {
                      email = value;
                    },
                    decoration: InputDecoration(
                        border: InputBorder.none, hintText: 'Email'),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 219, 228, 235),
                      borderRadius: BorderRadius.circular(12)),
                  child: TextField(
                    obscureText: true,
                    onChanged: (value) {
                      password = value;
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'password',
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 216, 157, 70),
                      borderRadius: BorderRadius.circular(12)),
                  child: TextButton(
                      onPressed: () async {
                        
                        try {
                          final user = await _auth.signInWithEmailAndPassword(
                              email: email, password: password);
          
                          if (user != (null)) {
                            cherche();
                            Future.delayed(Duration(seconds: 3), () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        categorie(email: email)),
                              );
                            });
                          }
                        } catch (e) {
                          showModalBottomSheet(
                              context: context,
                              builder: (context) => Container(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                            color: Colors.white,
                                            child: Center(
                                              child: Image.asset(
                                                "images/ereorani.gif",
                                                height: 140,
                                                width: 140,
                                              ),
                                            )),
                                        Container(
                                          color: Colors.red,
                                          child: Text(
                                            "حدث خطأ في البيانات يرجي إعادة المحاولة",
                                            style: TextStyle(
                                                fontSize: 25,
                                                color: Colors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Text(
                                            "- كلمة السر أو البريد الإلكتروني غير صحيح",
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ));
                        }
                      },
                      child: Text(
                        "تسجيل الدخول",
                        style: TextStyle(fontSize: 25, color: Colors.white),
                      )),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => ajoute()),
                        );
                      },
                      child: Text(
                        "إنشاء حساب جديد",
                        style: TextStyle(
                          fontSize: 20,
                          color: const Color.fromARGB(255, 235, 201, 14),
                        ),
                      ))
                ]),
                SizedBox(
                  height: 10,
                ),
                if(imgee)
                  Image.asset("images/spineer.gif",height: 80,width: 80,color: Colors.white,)
                
              ],
            ),
          ),
        ));
  }
}
