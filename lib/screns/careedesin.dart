import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/dictionair.dart';
import 'package:flutter_application_signelongage/screns/motspage.dart';
import 'package:flutter_application_signelongage/screns/notee.dart';
import 'package:flutter_application_signelongage/screns/traduction.dart';

class Careedesin extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String id;
   
  


  Careedesin(this.title, this.imageUrl, this.id);
  void selectcategori(BuildContext ctx) {
    if(this.id=='Dictionair'){
    Navigator.of(ctx).push(MaterialPageRoute(builder: (c) => Dictionair()));
    }
    
    if(this.id=='family'||this.id=='responsive'||this.id=='days'
    ||this.id=='number'||this.id=='plus2'||this.id=='cpmunication' ||this.id=='color'||this.id=='alpha'){
      Navigator.of(ctx).push(MaterialPageRoute(builder: (c) => motspage(id,title)));
    }
    if(this.id=='note'){
      Navigator.of(ctx).push(MaterialPageRoute(builder: (c) => notee()));
    }
    if(this.id=='translate'){
      Navigator.of(ctx).push(MaterialPageRoute(builder: (c) => traduction()));
    }
  
    
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => selectcategori(context),
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(imageUrl,height:600)),
          Container(
              width: 190,
              height: 300,
              alignment: Alignment.center,
              child: Text(
                title,
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(15),
              ))
        ],
      ),
    );
  }
}
