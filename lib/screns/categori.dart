import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/chonge.dart';
import 'package:flutter_application_signelongage/deconexion.dart';
import 'package:flutter_application_signelongage/screns/careedesin.dart';
import 'package:flutter_application_signelongage/screns/changepassword.dart';
import 'package:flutter_application_signelongage/screns/data.dart';
import 'package:flutter_application_signelongage/screns/rootpage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class categorie extends StatefulWidget {
  @override
  final String email;
  const categorie({Key? key, required this.email}) : super(key: key);
  _categori createState() => _categori();
}

class _categori extends State<categorie> {
  String username = "";
  String password = "";
  String situation = "";
  
  Future<void> fetchUserWithEmail(String email) async {
    {
      QuerySnapshot collecton = await FirebaseFirestore.instance
          .collection('utilisateur')
          .where('email', isEqualTo: email)
          .get();

      if (collecton.docs.isNotEmpty) {
        setState(() {
          username = (collecton.docs.first['user']);
          password = (collecton.docs.first['password']);
          email = (collecton.docs.first['email']);
          situation = (collecton.docs.first['situation']);
        });
      } else {
        print('لا يوجد مستخدم بهذا البريد الإلكتروني');
      }
    }
  }

  @override
  void initState() {
    super.initState();

    setState(() {
      fetchUserWithEmail(widget.email);
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 190, 203, 224),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 14, 108, 185),
          centerTitle: true,
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
          title: Text(
            "التصنيفات",
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
        ),
        drawer: Drawer(
          backgroundColor: const Color.fromARGB(255, 234, 236, 238),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(
              padding: EdgeInsets.only(top: 45, right: 20),
              height: 100,
              child: Text("القائمة",
                  style: TextStyle(fontSize: 30, color: Colors.white)),
              color: const Color.fromARGB(255, 6, 102, 180),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              child: Image.asset(
                "images/profile.png",
                height: 120,
                width: 120,
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              username,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 60,
            ),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Icon(Icons.info),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "معلوماتك الشحصية",
                    style: TextStyle(fontSize: 20),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 197, 195, 192),
                  borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Icon(Icons.person),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    username,
                    style: TextStyle(fontSize: 20),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 197, 195, 192),
                  borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.email),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.email,
                    style: TextStyle(fontSize: 15),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 197, 195, 192),
                  borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(FontAwesomeIcons.earDeaf),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    situation,
                    style: TextStyle(fontSize: 20),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Icon(Icons.settings),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "الإعدادت و الخصوصية",
                    style: TextStyle(fontSize: 20),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 47,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 197, 195, 192),
                  borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: ListTile(
                leading: Icon(
                  Icons.person,
                  color: Colors.black,
                ),
                title: Text(
                  "تغير إسم المستخدم",
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  showDialog(context: context, builder: (context) => chonge(email: widget.email));
                },
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 47,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 197, 195, 192),
                  borderRadius: BorderRadius.circular(20)),
              padding: EdgeInsets.symmetric(
                horizontal: 10,
              ),
              child: ListTile(
                leading: Icon(
                  Icons.security,
                  color: Colors.black,
                ),
                title: Text(
                  "تغير كلمة السر",
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  showDialog(
                      context: context, builder: (context) => chongpassword(email: widget.email,));
                },
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 214, 162, 66)),
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: ListTile(
                leading: Icon(
                  Icons.logout,
                  color: Colors.black,
                ),
                title: Text(
                  "تسجيل الخروج",
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  showDialog(
                      context: context, builder: (context) => deconexion());
                },
              ),
            )
          ]),
        ),
        body: GridView(
          padding: EdgeInsets.all(10),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            childAspectRatio: 6 / 8,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          children: modelsdata
              .map((categoridata) => Careedesin(
                  categoridata.title, categoridata.imageurl, categoridata.id))
              .toList(),
        ));
  }
}
