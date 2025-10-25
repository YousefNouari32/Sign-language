import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_signelongage/screns/categori.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';

class ajoute extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<ajoute> {
  @override
  void initState() {
    super.initState();


  }

  final _auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  String email = "";
  String password = "";
  String passwordv = "";
  String username = "";
  String situation = "";
  bool chek = false;
  bool chek2 = false;
  bool motpsverifi() {
    if (password == passwordv) {
      return true;
    } else {
      return false;
    }
  }

  bool vidtextfild() {
    if (email == "" ||
        password == "" ||
        passwordv == "" ||
        username == "" ||
        chek2 == false) {
      return false;
    } else {
      return true;
    }
  }

  Widget ereur() {
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 9, 58, 99),
        leading: IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => rootpage()),
              );
            },
            icon: Icon(Icons.arrow_back)),
      ),
      backgroundColor: const Color.fromARGB(255, 9, 58, 99),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 20,
              ),
              Container(
                color: const Color.fromARGB(255, 9, 58, 99),
                child: Text(
                  "إنشاء حساب",
                  style: TextStyle(
                    fontSize: 35,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                  child: Text(
                "الرجاء قم بإدخال البيانات",
                style: TextStyle(
                    color: const Color.fromARGB(255, 235, 201, 14), fontSize: 20),
                textAlign: TextAlign.center,
              )),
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
                  onChanged: (value) {
                    username = value;
                  },
                  decoration: InputDecoration(
                      border: InputBorder.none, hintText: 'Username'),
                ),
              ),
              SizedBox(
                height: 25,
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
                height: 25,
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
                height: 25,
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
                    passwordv = value;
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
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Checkbox(
                        checkColor: Colors.black,
                        activeColor: Colors.white,
                        side: BorderSide(color: Colors.white),
                        value: chek,
                        onChanged: (value) {
                          setState(() {
                            chek = value!;
                          });
                        }),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      "هل أنت من فئة الصم و البكم ",
                      style: TextStyle(
                        fontSize: 20,
                        color: const Color.fromARGB(255, 243, 243, 242),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Checkbox(
                        checkColor: Colors.black,
                        activeColor: Colors.white,
                        side: BorderSide(color: Colors.white),
                        value: chek2,
                        onChanged: (value) {
                          setState(() {
                            chek2 = value!;
                          });
                        }),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      "وافق عل جميع شروط الإستخدام",
                      style: TextStyle(
                          fontSize: 20,
                          color: const Color.fromARGB(255, 235, 201, 14)),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 70,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                    color: vidtextfild()
                        ? const Color.fromARGB(255, 216, 157, 70)
                        : const Color.fromARGB(255, 151, 150, 148),
                    borderRadius: BorderRadius.circular(12)),
                child: TextButton(
                    onPressed: vidtextfild()
                        ? () async {
                            try {
                              if (motpsverifi()) {
                                final newuser =
                                    await _auth.createUserWithEmailAndPassword(
                                        email: email, password: password);
                                if (chek == true) {
                                  situation = "فئة الصم و البكم";
                                } else {
                                  situation = "سليم";
                                }
                                setState(() {
                                  firestore
                                      .collection('utilisateur')
                                      .doc(email)
                                      .set({
                                    "email": email,
                                    "password": password,
                                    "user": username,
                                    "situation":situation,
                                  });
                                });
        
                                showModalBottomSheet(
                                    context: context,
                                    builder: (context) => Container(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              SizedBox(
                                                height: 30,
                                              ),
                                              Container(
                                                  child: Center(
                                                child: Image.asset(
                                                  "images/coreectanim.gif",
                                                  height: 100,
                                                  width: 100,
                                                ),
                                              )),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Container(
                                                child: Text(
                                                  "نجاح",
                                                  style: TextStyle(
                                                      fontSize: 25,
                                                      color: Colors.black),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 20,
                                              ),
                                              Container(
                                                color: const Color.fromARGB(
                                                    255, 67, 173, 115),
                                                child: Text(
                                                  "تم إنشاء حسابك بنجاح",
                                                  style: TextStyle(
                                                      fontSize: 25,
                                                      color: Colors.white),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 40,
                                              ),
                                              Container(
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: 30),
                                                  decoration: BoxDecoration(
                                                      color: const Color.fromARGB(
                                                          255, 67, 173, 115),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12)),
                                                  child: TextButton(
                                                      onPressed: () {
                                                        Navigator.pushReplacement(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  categorie(
                                                                      email:
                                                                          email)),
                                                        );
                                                      },
                                                      child: Text(
                                                        "تسجيل الدخول",
                                                        style: TextStyle(
                                                            fontSize: 25,
                                                            color: Colors.white),
                                                      )))
                                            ],
                                          ),
                                        ));
                              } else {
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
                                                  "- كلمة السر يجب تحتوي علا 6 احرف على الأٌقل",
                                                  style: TextStyle(fontSize: 20),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 10),
                                                child: Text(
                                                  "- البريد الإلكتروني يجب أن يكون غير مسجل من قبل",
                                                  style: TextStyle(fontSize: 20),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 10),
                                                child: Text(
                                                  "- كلمة السر يجب أن تكونا متطابقتان",
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ));
                              }
                              ;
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
                                                "- كلمة السر يجب تحتوي علا 6 احرف على الأٌقل",
                                                style: TextStyle(fontSize: 20),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10),
                                              child: Text(
                                                "- البريد الإلكتروني يجب أن يكون غير مسجل من قبل",
                                                style: TextStyle(fontSize: 20),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10),
                                              child: Text(
                                                "- كلمة السر يجب أن تكونا متطابقتان",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ));
                            }
                          }
                        : null,
                    child: Text(
                      "إنشاء",
                      style: TextStyle(fontSize: 25, color: Colors.white),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
