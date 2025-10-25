import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';

class chonge extends StatefulWidget {
  @override
  final String email;
  const chonge({Key? key, required this.email}) : super(key: key);
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<chonge> {
  @override
  void initState() {
    super.initState();
  }

  String nvuser = "";
  String tex = "سيؤدي تغيير اسم المستخدم الخاص بك إلى إعادة تسجيل دخولك.";
  Color colur = Colors.black;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  void updateUser(String nvuser) async {
    try {
      await firestore.collection('utilisateur').doc(widget.email).update({
        'user': nvuser,
      });
      print("تم تحديث الاسم بنجاح");
    } catch (e) {
      print("حدث خطأ: $e");
    }
  }

  bool virfuser() {
    bool n = true;
    if (nvuser.length < 6) {
      n = false;
      setState(() {
        colur = Colors.red;
        tex = "إسم المستخدم يجب أن يحتوي علا الأقل 6 أحرف";
      });
    }
    return n;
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
                  const SizedBox(height: 10),
                  const Text(
                    "اسم المستخدم",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tex,
                    style: TextStyle(color: colur),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    onChanged: (value) {
                      nvuser = value;
                    },
                    decoration: InputDecoration(
                      hintText: "إسم المستحدم الجديد",
                      prefixIcon: const Icon(Icons.person, color: Colors.black),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: 400,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 241, 187, 24),
                        borderRadius: BorderRadius.circular(20)),
                    child: TextButton(
                        onPressed: () {
                          if (virfuser()) {
                            updateUser(nvuser);
                            Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => rootpage()),
                      (Route<dynamic> route) => false,
                        );
                          };
                        },
                        child: Text(
                          "حفظ",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        )),
                  )
                ],
              )),
        ),
      ),
    );
  }
}
