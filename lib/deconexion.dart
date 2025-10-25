import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/categori.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';


class deconexion extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<deconexion> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(40),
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
                  "تسجيل الخروج",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Text(
                  "هل فعلا تريد تسجيل الخروج من حسابك .",
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 10,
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
                        
                        
                          
                      Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => rootpage()),
                      (Route<dynamic> route) => false,
                        );
                        
                      },
                      child: Text(
                        "خروج",
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      )),
                )
              ],
            )),
      ),
    );
  }
}
