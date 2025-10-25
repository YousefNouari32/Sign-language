import 'package:flutter/material.dart';
import 'package:flutter_application_signelongage/screns/signemot.dart';

class Motsdesin extends StatelessWidget {
  final String title;
  final String video;
  final List liste;

  Motsdesin(this.title, this.video,this.liste);

  void selectedmots(BuildContext ctx) {
    Navigator.of(ctx).push(MaterialPageRoute(
        builder: (c) => signemot(
              title,
              video,
              liste
            )));
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => selectedmots(context),
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
          ),
          Container(
              width: 190,
              height: 200,
              alignment: Alignment.center,
              child: Text(
                title,
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 21, 66, 126).withOpacity(0.7),
                borderRadius: BorderRadius.circular(15),
              )),
        ],
      ),
    );
  }
}
