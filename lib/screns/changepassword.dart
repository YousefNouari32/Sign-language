import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class chongpassword extends StatefulWidget {
  @override
  final String email;
  const chongpassword({Key? key, required this.email}) : super(key: key);
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<chongpassword> {
  @override
  void initState() {
    super.initState();
  }

  final _auth = FirebaseAuth.instance.currentUser;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  String nvpassword = "";
  String nvpassword2 = "";
  String tex = "سيؤدي تغيير كلمة السر الخاصة بك إلى إعادة تسجيل دخولك.";
  Color colur = Colors.grey;
  void changePassword2(String nvpassword) async {
    try {
      await firestore.collection('utilisateur').doc(widget.email).update({
        'password': nvpassword,
      });
      print("تم تحديث الاسم بنجاح");
    } catch (e) {
      print("حدث خطأ: $e");
    }
  }

  bool virif() {
    bool vr = true;
    if (nvpassword != nvpassword2) {
      setState(() {
        tex = "كلمة السر التي أدخلتها غير متطابقة";
        colur = Colors.red;
      });
      vr = false;
    }
    ;
    if (nvpassword.isEmpty && nvpassword2.isEmpty) {
      setState(() {
        tex = "يرجي إدخال المعلومات";
        colur = Colors.red;
      });
      vr = false;
    }
    if (nvpassword.length < 6 && nvpassword2.length < 6) {
      setState(() {
        tex = "كلمة السر يجب أن تحتوي علا 6 احرف";
        colur = Colors.red;
      });
      vr = false;
    }
    return vr;
  }

  Future<void> changePassword(String nvpassword) async {
    try {
      if (_auth != null) {
        await _auth.updatePassword(nvpassword);
        print("تم تغيير كلمة المرور بنجاح.");
      } else {
        print("لا يوجد مستخدم مسجل الدخول حالياً.");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        print("يجب إعادة تسجيل الدخول قبل تغيير كلمة المرور.");
        // هنا يمكن إعادة تسجيل الدخول ثم محاولة التغيير مرة أخرى
      } else {
        print('خطأ: ${e.message}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "كلمة السر",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      tex,
                      style: TextStyle(color: colur),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      onChanged: (value) {
                        nvpassword = value;
                      },
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "كلمة السر الجديدة",
                        prefixIcon:
                            const Icon(Icons.security, color: Colors.black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextField(
                      onChanged: (value) {
                        nvpassword2 = value;
                      },
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "تأكيد كلمة السر",
                        prefixIcon:
                            const Icon(Icons.security, color: Colors.black),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: 400,
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 241, 187, 24),
                          borderRadius: BorderRadius.circular(20)),
                      child: TextButton(
                          onPressed: () {
                            if (virif() == true) {
                              changePassword(nvpassword);
                              changePassword2(nvpassword);
                            Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => rootpage()),
                      (Route<dynamic> route) => false,
                        );
                            }
                            ;
                          },
                          child: Text(
                            "حفظ",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          )),
                    )
                  ],
                )),
          )),
    );
  }
}
