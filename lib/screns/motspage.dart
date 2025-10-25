import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/datadicsionair.dart';
import 'package:flutter_application_signelongage/screns/motsdesin.dart';

class motspage extends StatelessWidget {
  final String id;
  final String title;  
  motspage(this.id, this.title);
  @override
  Widget build(BuildContext context) {
     
    final fltertip = Trips_data.where((trip) {
      return trip.categories.contains(this.id);
    }).toList();
    return Scaffold(
        
        backgroundColor: const Color.fromARGB(255, 190, 203, 224),
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 14, 108, 185),
          title: Text(
            this.title,
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
        ),
        body: GridView(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 100,
              childAspectRatio: 7 / 8,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            children: fltertip.map((categoridata) => Motsdesin(
                    categoridata.title, categoridata.video,categoridata.liste))
                .toList(),
        )
          
          
        );
  }
}
