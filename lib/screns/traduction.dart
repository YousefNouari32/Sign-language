import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as st;

class traduction extends StatefulWidget {
  @override
  State<traduction> createState() => _traduction();
}

class _traduction extends State<traduction> {
  st.SpeechToText _speechToText = st.SpeechToText();
  String regonzidText = '';
  bool islisteing = false;
  List<String> word = [];
  String nb = '';
  @override
  void initState() {
    super.initState();
    
  }

  void initSpeechState() async {
    bool available = await _speechToText.initialize();

    if (!mounted) return;
    setState(() {
      islisteing = available;
    });
  }

  Widget startListeing() {
    initSpeechState();
    _speechToText.listen(
        localeId: 'ar',
        onResult: (
          result,
        ) {
          setState(() {
            regonzidText = result.recognizedWords;
            if (regonzidText == 'لوحه مفاتيح' ||
                regonzidText == 'قلم رصاص' ||
                regonzidText == 'اله حاسبه' ||
                regonzidText == 'مساء الخير' ||
                regonzidText == 'صباح الخير' ||
                regonzidText == 'ليله سعيده') {
              nb = regonzidText;
            } else {
              word = regonzidText.split(' ');
              word.remove('الى');
              word.remove('في');
              word.remove('حيث');
              word.remove('ان');
              word.remove('ثم');
              word.remove('لاكن');
              word.remove('حتى');

              nb = word[0];
            }
          });
          if (nb != 'لوحه مفاتيح' && nb != 'ليله سعيده' && nb != 'اله حاسبه' &&
          nb != 'صباح الخير' && nb != 'مساء الخير' && nb!='قلم رصاص') {
            Future.delayed(Duration(seconds: 4), () {
              setState(() {
                nb = word[1];
              });
            });

            Future.delayed(Duration(seconds: 8), () {
              setState(() {
                nb = word[2];
              });
            });

            Future.delayed(Duration(seconds: 12), () {
              setState(() {
                nb = word[3];
              });
            });

            Future.delayed(Duration(seconds: 16), () {
              setState(() {
                nb = word[4];
              });
            });
          }
        });

    setState(() {
      islisteing = true;
    });
    if (regonzidText == '') {
      return Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.symmetric(horizontal: 75),
          alignment: Alignment.centerRight,
          height: 450,
          width: 380,
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(
                height: 100,
              ),
              Image.asset(
                "images/recherch.gif",
                height: 200,
                width: 200,
              ),
              SizedBox(
                height: 1,
              ),
              Text(
                "   جاري البحث",
                style: TextStyle(fontSize: 30),
              )
            ],
          ));
    }
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      height: 450,
      width: 380,
      child: Image.asset(
        "images/$nb.gif",
        fit: BoxFit.fill,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "الترجمة الفورية",
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              startListeing(),
              SizedBox(
                height: 20,
              ),
              Container(
                height: MediaQuery.of(context).size.height / 8,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 237, 234),
                    border: Border.all(
                      color: const Color.fromARGB(255, 153, 147, 147),
                    ),
                    borderRadius: BorderRadius.circular(10)),
                child: Text(
                  regonzidText.isNotEmpty ? regonzidText : "",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Stack(children: [
                Container(
                  height: 80,
                  width: 78,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: IconButton(
                    onPressed: startListeing,
                    icon: Icon(islisteing ? Icons.mic : Icons.mic_none),
                    iconSize: 60,
                    color: islisteing ? Colors.white : Colors.red,
                  ),
                ),
              ]),
            ],
          ),
        ));
  }
}
