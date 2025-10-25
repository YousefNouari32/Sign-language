import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/careedesin.dart';
import 'package:flutter_application_signelongage/screns/datadicsionair.dart';


class Dictionair extends StatelessWidget {
   
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 190, 203, 224),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 14, 108, 185),
        title: Text("قاموس لغة الإشارة",style: TextStyle(fontSize: 25,color: Colors.white),),),
      body: GridView(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent:200,
          childAspectRatio: 7/8,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          ),
        children: dictionsdata.map( 
          (categoridata)=> Careedesin(categoridata.title,categoridata.imageurl,categoridata.id) ).toList(),
      )
    );
  }
}


