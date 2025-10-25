import 'package:flutter/material.dart';

class signemot extends StatelessWidget {
  final String title;
  final String video;
  final List liste;
  const signemot(this.title, this.video, this.liste);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 14, 108, 185),
        centerTitle: true,
        title: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
      body: SingleChildScrollView( 
      child:  Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 600,
            width: 410,
            child: Image.asset(
              video,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "المرادفات",
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  height: 50,
                  width: 100,
                  color: const Color.fromARGB(255, 236, 97, 4),
                  child: Text(
                    liste[0],
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white,fontSize: 20),
                  )),
              SizedBox(
                width: 20,
              ),
              Container(
                  width: 100,
                  color: const Color.fromARGB(255, 236, 97, 4),
                  height: 50,
                  child: Text(
                    liste[1],
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white,fontSize: 20),
                  )),
              SizedBox(
                width: 20,
              ),
              Container(
                
                  width: 100,
                  color: const Color.fromARGB(255, 236, 97, 4),
                  height: 50,
                  child: Text(
                    liste[2],
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white,fontSize: 20),
                  )),
            ],
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
      )
    );
  }
}
