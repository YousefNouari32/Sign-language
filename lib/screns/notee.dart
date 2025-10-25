import 'package:flutter/material.dart';

import 'package:flutter_tts/flutter_tts.dart';

class notee extends StatefulWidget {
  const notee({super.key});

  @override
  State<notee> createState() => _notee();
}

class _notee extends State<notee> {
  FlutterTts flutterTts = FlutterTts();
  final TextEditingController _TextEditingController = TextEditingController();
  Future _speak(String text, double volume, pitch, rate) async {
    await flutterTts.speak(text);
    await flutterTts.setLanguage("ar"); // تعيين اللغة إلى العربية
    await flutterTts.setVolume(volume);
    await flutterTts.setPitch(pitch);
    await flutterTts.setSpeechRate(rate);
    
    
  }

  double volume = 1;
  double rate = 0.5;
  double pitch = 1;
  @override
  @override
  Widget build(BuildContext) {
    return Scaffold(
      
      backgroundColor: const Color.fromARGB(255, 222, 230, 243),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 14, 108, 185),
        centerTitle: true,
        title: Text(
          'الكتابة',
          style: TextStyle(fontSize: 25, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                cursorColor: Colors.black,
              
                textAlignVertical: TextAlignVertical.center,
                maxLines: 10,
                controller: _TextEditingController,
                decoration: InputDecoration(
                     fillColor: const Color.fromARGB(255, 234, 236, 247),
                     filled: true,
                    focusColor: Colors.black,
                    
                    hintText: 'أكتب النص',
                    counterStyle: TextStyle(height: 10),
                    focusedBorder: OutlineInputBorder(
                      
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.blue)
                        )

                        ),

              ),
              Row(
                children: [
                  Text('volume'),
                  Expanded(
                    child: Slider(
                        thumbColor: Colors.blue,
                        activeColor: Colors.blue,
                        max: 1,
                        value: volume,
                        onChanged: (value) {
                          setState(() {
                            volume = value;
                          });
                        }),
                  ),
                  Text(volume.toStringAsFixed(2))
                ],
              ),
              Row(
                children: [
                  Text('rate'),
                  Expanded(
                    child: Slider(
                        thumbColor: Colors.blue,
                        activeColor: Colors.blue,
                        max: 2,
                        value: rate,
                        onChanged: (value) {
                          setState(() {
                            rate = value;
                          });
                        }),
                  ),
                  Text(rate.toStringAsFixed(2))
                ],
              ),
              Row(
                children: [
                  Text('Pitch'),
                  Expanded(
                    child: Slider(
                        thumbColor: Colors.blue,
                        activeColor: Colors.blue,
                        max: 2,
                        value: pitch,
                        onChanged: (value) {
                          setState(() {
                            pitch = value;
                          });
                        }),
                  ),
                  Text(pitch.toStringAsFixed(2))
                ],
              ),
              SizedBox(
               height: 30,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 17, 132, 226),
                  minimumSize: Size(250, 60)
                  ),
                  onPressed: () =>  _speak(_TextEditingController.text, volume, pitch,rate),
                  child: Text('تشغيل',style: TextStyle(color: Colors.white,fontSize: 25),)),

                  SizedBox(
               height: 30,
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 17, 132, 226),
                  minimumSize: Size(250, 60)
                  ),
                  onPressed: (){
                  setState(() {
                    volume = 1;
                    rate = 0.5;
                    pitch = 1;
                  });
                  },
                  child: Text('الحالة العادية',style: TextStyle(color: Colors.white,fontSize: 25),))
            ],
          ),
        ),
      ),
    );
  }
}
