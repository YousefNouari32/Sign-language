import 'package:flutter_application_signelongage/screns/model.dart';
import 'package:flutter_application_signelongage/screns/trips.dart';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class datadicsionair extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<datadicsionair> {
  int i = 0;
  List listee = [];
  Future redDat() async {
    var url = "http://192.168.1.9/dtabassdone/redDat.php";
    var res = await http.get(Uri.parse(url));
    if (res.statusCode == 200) {
      var red = jsonDecode(res.body);
      setState(() {
        listee.addAll(red);
        
      });
    }
  }

  void selct() {
    setState(() {
      for (i = 0; i < listee.length; i++) {
        Trips_data.addAll([
          Trip(
              title: listee[i]['id'],
              video: listee[i]['image'],
              categories: listee[i]['categori'],
              liste: listee[i]['categori']),
        ]);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    getdat();
  }

  getdat() async {
    await redDat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}

const dictionsdata = const [
  Model(
    id: 'family',
    title: 'العائلة',
    imageurl: 'images/family.png',
  ),
  Model(
    id: 'responsive',
    title: 'الأغراض',
    imageurl: 'images/responsive.png',
  ),
  Model(
    id: 'days',
    title: 'التقويم الزمني',
    imageurl: 'images/calendar.png',
  ),
  Model(
    id: 'number',
    title: 'الأرقام',
    imageurl: 'images/number.png',
  ),
  Model(
    id: 'alpha',
    title: 'الحروف',
    imageurl: 'images/الحروف.png',
  ),
  Model(
    id: 'cpmunication',
    title: 'عبارات',
    imageurl: 'images/cpmunication.png',
  ),
  Model(
    id: 'color',
    title: 'الألوان',
    imageurl: 'images/color.png',
  ),
  Model(
    id: 'plus2',
    title: 'اشياء أخرى',
    imageurl: 'images/plus2.png',
  ),
];
var Trips_data = [
  Trip(
    title: 'العائلة',
    video: 'images/العائله.gif',
    categories: 'family',
    liste: ['اسرة', 'اهل', 'اقارب'],
  ),
  Trip(
    title: 'الأب',
    video: 'images/الاب.gif',
    categories: 'family',
    liste: ['الوالد', 'رب الاسرة', ''],
  ),
  Trip(
    title: 'الأم',
    video: 'images/الام.gif',
    categories: 'family',
    liste: ['الوالدة', 'المربية', ''],
  ),
  Trip(
    title: 'الأخ',
    video: 'images/الاخ.gif',
    categories: 'family',
    liste: ['اخي', 'الشقيق', ' '],
  ),
  Trip(
    title: 'الأخت',
    video: 'images/الاخت.gif',
    categories: 'family',
    liste: ['اختي', 'الشقيقة', ' '],
  ),
  Trip(
    title: 'العم',
    video: 'images/العم.gif',
    categories: 'family',
    liste: ['أخ الاب', ' ', ' '],
  ),
  Trip(
    title: 'العمة',
    video: 'images/العمه.gif',
    categories: 'family',
    liste: ['اخت الاب', ' ', ' '],
  ),
  Trip(
    title: 'الجد',
    video: 'images/الجد.gif',
    categories: 'family',
    liste: ['أب الأب', 'أب الأم', ' '],
  ),
  Trip(
    title: 'الجدة',
    video: 'images/الجده.gif',
    categories: 'family',
    liste: ['أم الأب', 'أم الأم', ' '],
  ),
  Trip(
    title: 'إبن العم',
    video: 'images/ابن العم.gif',
    categories: 'family',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'إبن الاخ',
    video: 'images/ابن الاخ.gif',
    categories: 'family',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '   إبن الاخت',
    video: 'images/ابن الاخت.gif',
    categories: 'family',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أطفال',
    video: 'images/اطفال.gif',
    categories: 'family',
    liste: ['فتيان', 'صغار', 'قصر'],
  ),
  Trip(
    title: 'رجل',
    video: 'images/رجل.gif',
    categories: 'family',
    liste: ['فرد', 'فتى', 'سيد'],
  ),
  Trip(
    title: 'إمراة',
    video: 'images/امراه.gif',
    categories: 'family',
    liste: ['سيدة', 'فتاة', ' '],
  ),
  Trip(
    title: 'الإبن',
    video: 'images/الابن.gif',
    categories: 'family',
    liste: ['النجل', ' ', ' '],
  ),
  Trip(
    title: 'الحفيد',
    video: 'images/حفيد.gif',
    categories: 'family',
    liste: ['ابن الإبن', 'ابن البنت', ' '],
  ),
  Trip(
    title: 'ولد',
    video: 'images/ولد.gif',
    categories: 'family',
    liste: ['فتى', 'شاب', ' '],
  ),
  Trip(
    title: 'بنت',
    video: 'images/البنت.gif',
    categories: 'family',
    liste: ['فتاة', 'شابة', ' '],
  ),
  Trip(
    title: 'رضيع',
    video: 'images/رضيع.gif',
    categories: 'family',
    liste: ['مولود', '', ''],
  ),
  Trip(
    title: 'شخص',
    video: 'images/شخص.gif',
    categories: 'family',
    liste: ['انسان', 'كائن بشري', ''],
  ),
  Trip(
    title: 'كاميرا',
    video: 'images/كاميرا.gif',
    categories: 'responsive',
    liste: ['الة التصوير', 'جهاز التصوير', ' '],
  ),
  Trip(
    title: '   لوحة مفاتيح',
    video: 'images/لوحه مفاتيح.gif',
    categories: 'responsive',
    liste: ['لوحة كتابة', 'لوحة إدخال', ' '],
  ),
  Trip(
    title: 'DVD',
    video: 'images/تي في دي.gif',
    categories: 'responsive',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'التلفاز',
    video: 'images/التلفاز.gif',
    categories: 'responsive',
    liste: ['التلفزيون', 'شاشة العرض', ''],
  ),
  Trip(
    title: 'حاسوب',
    video: 'images/الحاسوب.gif',
    categories: 'responsive',
    liste: ['كمبيوتر', 'الحاسب الألي', ' '],
  ),
  Trip(
    title: 'بطارية',
    video: 'images/بطاريه.gif',
    categories: 'responsive',
    liste: ['شاحن', 'مصدر طاقة', ' وحدة طاقة'],
  ),
  Trip(
    title: '   ألة حاسبة',
    video: 'images/اله حاسبه.gif',
    categories: 'responsive',
    liste: ['حاسبة', 'جهاز حسابي', ''],
  ),
  Trip(
    title: 'الهاتف',
    video: 'images/الهاتف.gif',
    categories: 'responsive',
    liste: ['جوال', 'تليفون', 'موبايل'],
  ),
  Trip(
    title: 'بطاقة',
    video: 'images/بطاقه.gif',
    categories: 'responsive',
    liste: ['تذكرة', ' ', ' '],
  ),
  Trip(
    title: 'سكين',
    video: 'images/سكين.gif',
    categories: 'responsive',
    liste: ['خنجر', ' ', ' '],
  ),
  Trip(
    title: 'مقص',
    video: 'images/مقص.gif',
    categories: 'responsive',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'طاولة',
    video: 'images/طاوله.gif',
    categories: 'responsive',
    liste: ['مائدة', ' ', ' '],
  ),
  Trip(
    title: 'مسطرة',
    video: 'images/مسطره.gif',
    categories: 'responsive',
    liste: ['مقياس', 'أداة قياس', ''],
  ),
  Trip(
    title: 'شاشة',
    video: 'images/شاشه.gif',
    categories: 'responsive',
    liste: ['جهاز العرض', '', ''],
  ),
  Trip(
    title: '   قلم رصاص',
    video: 'images/قلم رصاص.gif',
    categories: 'responsive',
    liste: ['قلم خشب', 'قلم رسم', ' '],
  ),
  Trip(
    title: 'محفظة',
    video: 'images/محفظه.gif',
    categories: 'responsive',
    liste: ['حقيبة', ' ', ' '],
  ),
  Trip(
    title: 'مدفأة',
    video: 'images/مدفاه.gif',
    categories: 'responsive',
    liste: ['سخان', '', ' '],
  ),
  Trip(
    title: 'كتاب',
    video: 'images/كتاب.gif',
    categories: 'responsive',
    liste: ['مجلَّد', '', ''],
  ),
  Trip(
    title: 'دفتر',
    video: 'images/دفتر.gif',
    categories: 'responsive',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '0',
    video: 'images/صفر.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '1',
    video: 'images/واحد.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '2',
    video: 'images/اثنان.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '3',
    video: 'images/ثلاثه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '4',
    video: 'images/اربعه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '5',
    video: 'images/خمسه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '6',
    video: 'images/سته.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '7',
    video: 'images/سبعه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '8',
    video: 'images/ثمانيه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '9',
    video: 'images/تسعه.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '10',
    video: 'images/10.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '20',
    video: 'images/20.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '30',
    video: 'images/30.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '40',
    video: 'images/40.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '50',
    video: 'images/50.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '60',
    video: 'images/60.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '70',
    video: 'images/70.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '80',
    video: 'images/80.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '90',
    video: 'images/90.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '100',
    video: 'images/100.gif',
    categories: 'number',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'جانفي',
    video: 'images/جانفي.gif',
    categories: 'days',
    liste: ['يناير', ' ', ' '],
  ),
  Trip(
    title: 'فيفري',
    video: 'images/فيفري.gif',
    categories: 'days',
    liste: ['فبراير', ' ', ' '],
  ),
  Trip(
    title: 'مارس',
    video: 'images/مارس.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أفريل',
    video: 'images/ابريل.gif',
    categories: 'days',
    liste: ['ابريل', ' ', ' '],
  ),
  Trip(
    title: 'ماي',
    video: 'images/ماي.gif',
    categories: 'days',
    liste: ['مايو', ' ', ' '],
  ),
  Trip(
    title: 'جوان',
    video: 'images/جوان.gif',
    categories: 'days',
    liste: ['يونيو', ' ', ' '],
  ),
  Trip(
    title: 'جويلية',
    video: 'images/جويليه.gif',
    categories: 'days',
    liste: ['يوليو', ' ', ' '],
  ),
  Trip(
    title: 'أوت',
    video: 'images/اوت.gif',
    categories: 'days',
    liste: ['أغسطس', ' ', ' '],
  ),
  Trip(
    title: 'سبتمبر',
    video: 'images/سبتمبر.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أكتوبر',
    video: 'images/اكتوبر.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'نوفمبر',
    video: 'images/نوفمبر.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'ديسمبر',
    video: 'images/ديسمبر.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'السبت',
    video: 'images/السبت.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الأحد',
    video: 'images/الاحد.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الإثنين',
    video: 'images/اثنين.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الثلاثاء',
    video: 'images/الثلاثاء.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الأربعاء',
    video: 'images/الاربعاء.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الخميس',
    video: 'images/الخميس.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الجمعة',
    video: 'images/الجمعه.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'شهر',
    video: 'images/شهر.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أسبوع',
    video: 'images/اسبوع.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'سنة',
    video: 'images/سنه.gif',
    categories: 'days',
    liste: ['عام', 'موسم', ' '],
  ),
  Trip(
    title: 'اليوم',
    video: 'images/اليوم.gif',
    categories: 'days',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'صحراء',
    video: 'images/صحراء.gif',
    categories: 'plus2',
    liste: ['فلاة', 'دهناء', ' '],
  ),
  Trip(
    title: 'ثلج',
    video: 'images/ثلج.gif',
    categories: 'plus2',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'حقل',
    video: 'images/حقل.gif',
    categories: 'plus2',
    liste: ['مزرعة', 'أرض زراعية', ' '],
  ),
  Trip(
    title: 'الله',
    video: 'images/الله.gif',
    categories: 'plus2',
    liste: ['الرب', 'الخالق', ' '],
  ),
  Trip(
    title: 'شجره',
    video: 'images/شجره.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'ديك',
    video: 'images/ديك.gif',
    categories: 'plus2',
    liste: ['دجاجة', 'ديك رومي', ' '],
  ),
  Trip(
    title: 'أرنب',
    video: 'images/ارنب.gif',
    categories: 'plus2',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'جمل',
    video: 'images/جمل.gif',
    categories: 'plus2',
    liste: ['بعير', 'ناقة', ' '],
  ),
  Trip(
    title: 'كلب',
    video: 'images/كلب.gif',
    categories: 'plus2',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'قط',
    video: 'images/القط.gif',
    categories: 'plus2',
    liste: ['الهر', 'سنّور', ' '],
  ),
  Trip(
    title: 'شارع',
    video: 'images/شارع.gif',
    categories: 'plus2',
    liste: ['ممر', 'درب', ' '],
  ),
  Trip(
    title: 'طيار',
    video: 'images/طيار.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أستاذ',
    video: 'images/استاذ.gif',
    categories: 'plus2',
    liste: ['معلم', 'مدرس', ' '],
  ),
  Trip(
    title: 'إشارة',
    video: 'images/اشاره.gif',
    categories: 'plus2',
    liste: ['علامة', 'رمز', ' '],
  ),
  Trip(
    title: 'النقود',
    video: 'images/النقود.gif',
    categories: 'plus2',
    liste: ['دراهم', 'أموال', ' '],
  ),
  Trip(
    title: 'مستشفى',
    video: 'images/مستشفى.gif',
    categories: 'plus2',
    liste: ['عيادة', 'مستوصف', 'مركز طبي'],
  ),
  Trip(
    title: 'هدية',
    video: 'images/هديه.gif',
    categories: 'plus2',
    liste: ['جائزة', 'مكافأة', 'هبة'],
  ),
  Trip(
    title: 'جندي',
    video: 'images/جندي.gif',
    categories: 'plus2',
    liste: ['عسكري', 'محارب', 'مقاتل'],
  ),
  Trip(
    title: 'مدرسة',
    video: 'images/المدرسه.gif',
    categories: 'plus2',
    liste: ['معهد ', 'أكادمية', ' '],
  ),
  Trip(
    title: 'مطبخ',
    video: 'images/مطبخ.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'ملعقة',
    video: 'images/ملعقه.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'موسيقى',
    video: 'images/موسيقى.gif',
    categories: 'plus2',
    liste: ['ألحان', 'أنغام', 'معزوفة'],
  ),
  Trip(
    title: 'طبيب',
    video: 'images/طبيب.gif',
    categories: 'plus2',
    liste: ['دكتور', 'جراح', ' '],
  ),
  Trip(
    title: 'بناء',
    video: 'images/بناء.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'طريق',
    video: 'images/طريق.gif',
    categories: 'plus2',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'مكتبة',
    video: 'images/مكتبه.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'عطلة',
    video: 'images/عطله.gif',
    categories: 'plus2',
    liste: ['إجازة', 'راحة', 'فراغ'],
  ),
  Trip(
    title: 'علم',
    video: 'images/علم.gif',
    categories: 'plus2',
    liste: ['راية', 'شعار', ''],
  ),
  Trip(
    title: 'الأرض',
    video: 'images/الارض.gif',
    categories: 'plus2',
    liste: ['اليابسة', '', ''],
  ),
  Trip(
    title: 'الشمس',
    video: 'images/الشمس.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'سيارة',
    video: 'images/السياره.gif',
    categories: 'plus2',
    liste: ['مركبة', 'وسيلة نقل', ' '],
  ),
  Trip(
    title: 'سفينة',
    video: 'images/سفينه.gif',
    categories: 'plus2',
    liste: ['قارب', 'باخرة', 'زورق'],
  ),
  Trip(
    title: 'قطار',
    video: 'images/قطار.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'طائرة',
    video: 'images/طائره.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'وردة',
    video: 'images/ورده.gif',
    categories: 'plus2',
    liste: ['زهرة', '', ''],
  ),
  Trip(
    title: 'حصان',
    video: 'images/حصان.gif',
    categories: 'plus2',
    liste: ['فرس', 'جواد', 'خيل'],
  ),
  Trip(
    title: 'أسد',
    video: 'images/اسد.gif',
    categories: 'plus2',
    liste: ['ليث', 'السبع', ' '],
  ),
  Trip(
    title: 'الماء',
    video: 'images/الماء.gif',
    categories: 'plus2',
    liste: ['شراب', ' ', ' '],
  ),
  Trip(
    title: 'الخبز',
    video: 'images/الخبز.gif',
    categories: 'plus2',
    liste: ['رغيف', 'فطير', ' '],
  ),
  Trip(
    title: 'اللحم',
    video: 'images/اللحم.gif',
    categories: 'plus2',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الحليب',
    video: 'images/الحليب.gif',
    categories: 'plus2',
    liste: ['اللبن', ' ', ' '],
  ),
  Trip(
    title: 'مسافة',
    video: 'images/مسافه.gif',
    categories: 'plus2',
    liste: ['البعد', 'المدى', 'مسار'],
  ),
  Trip(
    title: 'أبيض',
    video: 'images/ابيض.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أسود',
    video: 'images/اسود.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أحمر',
    video: 'images/احمر.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الألوان',
    video: 'images/الوان.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الأزرق',
    video: 'images/ازرق.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أخضر',
    video: 'images/اخضر.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'أصفر',
    video: 'images/اصفر.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'برتقالي',
    video: 'images/برتقالي.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'بنفسجي',
    video: 'images/بنفسجي.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'بني',
    video: 'images/بني.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'رمادي',
    video: 'images/رمادي.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'الوردي',
    video: 'images/وردي.gif',
    categories: 'color',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '   مساء الخير',
    video: 'images/مساء الخير.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: '    ليلة سعيدة',
    video: 'images/ليله سعيده.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'يمشي',
    video: 'images/يمشي.gif',
    categories: 'cpmunication',
    liste: ['يخطو', 'يترجل', 'يسير'],
  ),
  Trip(
    title: 'حذف',
    video: 'images/حذف.gif',
    categories: 'cpmunication',
    liste: ['ازالة', 'مسح', 'شطب'],
  ),
  Trip(
    title: 'يشتري',
    video: 'images/يشتري.gif',
    categories: 'cpmunication',
    liste: ['يقتني', ' ', ' '],
  ),
  Trip(
    title: 'ضروري',
    video: 'images/ضروري.gif',
    categories: 'cpmunication',
    liste: ['أساسي', 'لازم', 'مهم'],
  ),
  Trip(
    title: '   صباح الخير',
    video: 'images/صباح الخير.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'يكتب',
    video: 'images/يكتب.gif',
    categories: 'cpmunication',
    liste: ['يدون', 'يسجل', 'يخط'],
  ),
  Trip(
    title: 'يأكل',
    video: 'images/ياكل.gif',
    categories: 'cpmunication',
    liste: ['يتناول', 'يبتلع', 'يتطعم'],
  ),
  Trip(
    title: 'شكرا',
    video: 'images/شكرا.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'افهم',
    video: 'images/يفهم.gif',
    categories: 'cpmunication',
    liste: ['أدرك', 'إستوعب', 'أفقه'],
  ),
  Trip(
    title: 'انتظر',
    video: 'images/انتظر.gif',
    categories: 'cpmunication',
    liste: ['ترقب', 'تمهل', ' '],
  ),
  Trip(
    title: 'أحسنت',
    video: 'images/احسنت.gif',
    categories: 'cpmunication',
    liste: ['جيد', 'ممتاز', ' '],
  ),
  Trip(
    title: 'خطأ',
    video: 'images/خطا.gif',
    categories: 'cpmunication',
    liste: ['غلط', 'خلل', ' '],
  ),
  Trip(
    title: 'صحيح',
    video: 'images/صحيح.gif',
    categories: 'cpmunication',
    liste: ['سليم', ' ', ' '],
  ),
  Trip(
    title: 'قتل',
    video: 'images/قتل.gif',
    categories: 'cpmunication',
    liste: ['فتك', 'ازهاق', ' '],
  ),
  Trip(
    title: 'خطير',
    video: 'images/خطير.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'صعب',
    video: 'images/صعب.gif',
    categories: 'cpmunication',
    liste: ['معقد', 'شاق', 'عسير'],
  ),
  Trip(
    title: 'لماذا',
    video: 'images/لماذا.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'كثيرة',
    video: 'images/كثيره.gif',
    categories: 'cpmunication',
    liste: ['عديدة', 'وفيرة', ' '],
  ),
  Trip(
    title: 'لا',
    video: 'images/لا.gif',
    categories: 'cpmunication',
    liste: ['لن', 'ابدا', 'ليس'],
  ),
  Trip(
    title: 'يشرح',
    video: 'images/يشرح.gif',
    categories: 'cpmunication',
    liste: ['يوضح', 'يفسر', 'يبين'],
  ),
  Trip(
    title: 'سهل',
    video: 'images/سهل.gif',
    categories: 'cpmunication',
    liste: ['يسير', 'بسيط', ' '],
  ),
  Trip(
    title: 'يبكي',
    video: 'images/يبكي.gif',
    categories: 'cpmunication',
    liste: ['يذرف الدموع', 'يدمع', ''],
  ),
  Trip(
    title: 'نعم',
    video: 'images/نعم.gif',
    categories: 'cpmunication',
    liste: ['بالطبع', 'بلا شك', ' '],
  ),
  Trip(
    title: ' كم',
    video: 'images/كم.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'ينظف',
    video: 'images/ينظف.gif',
    categories: 'cpmunication',
    liste: ['ينقي', 'يعقم', 'يمسح'],
  ),
  Trip(
    title: 'تأخر',
    video: 'images/تاخر.gif',
    categories: 'cpmunication',
    liste: ['تأجل', 'تماهل', ' '],
  ),
  Trip(
    title: 'يفعل',
    video: 'images/يفعل.gif',
    categories: 'cpmunication',
    liste: ['يقوم', 'ينفذ', ' '],
  ),
  Trip(
    title: 'يشرب',
    video: 'images/يشرب.gif',
    categories: 'cpmunication',
    liste: ['يروي', ' ', ' '],
  ),
  Trip(
    title: 'يختبئ',
    video: 'images/يختبئ.gif',
    categories: 'cpmunication',
    liste: ['يندس', 'يختفي', ' '],
  ),
  Trip(
    title: 'يهاجم',
    video: 'images/يهاجم.gif',
    categories: 'cpmunication',
    liste: ['يعتدي', ' ', ' '],
  ),
  Trip(
    title: 'ينام',
    video: 'images/ينام.gif',
    categories: 'cpmunication',
    liste: ['يرقد', 'ينعس', ' '],
  ),
  Trip(
    title: 'يعمل',
    video: 'images/يعمل.gif',
    categories: 'cpmunication',
    liste: ['يشتغل', 'ينجز', ' '],
  ),
  Trip(
    title: 'يبحث',
    video: 'images/يبحث.gif',
    categories: 'cpmunication',
    liste: ['يفتش', 'يستكشف', 'ينقب'],
  ),
  Trip(
    title: 'يختار',
    video: 'images/يختار.gif',
    categories: 'cpmunication',
    liste: ['ينتقي', 'يعين', 'يميز'],
  ),
  Trip(
    title: 'يدخن',
    video: 'images/يدخن.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'مقارنة',
    video: 'images/مقارنه.gif',
    categories: 'cpmunication',
    liste: ['مطابقة', 'مقابلة', 'موازنة'],
  ),
  Trip(
    title: 'يدافع',
    video: 'images/يدافع.gif',
    categories: 'cpmunication',
    liste: ['يحمي', 'يصون', ' '],
  ),
  Trip(
    title: 'يسمع',
    video: 'images/يسمع.gif',
    categories: 'cpmunication',
    liste: ['ينصت', 'يسغي', ''],
  ),
  Trip(
    title: 'يطلب',
    video: 'images/يطلب.gif',
    categories: 'cpmunication',
    liste: ['يستعين', ' ', ' '],
  ),
  Trip(
    title: 'أنت',
    video: 'images/انت.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'من',
    video: 'images/من.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'توقف',
    video: 'images/توقف.gif',
    categories: 'cpmunication',
    liste: [' ', ' ', ' '],
  ),
  Trip(
    title: 'جميل',
    video: 'images/جميل.gif',
    categories: 'cpmunication',
    liste: ['حسن', 'رائع', ' '],
  ),
  Trip(
    title: 'بارد',
    video: 'images/بارد.gif',
    categories: 'cpmunication',
    liste: ['صقيعي', 'قارس', ' '],
  ),
  Trip(
    title: 'ساخن',
    video: 'images/ساخن.gif',
    categories: 'cpmunication',
    liste: ['حار', 'ملتهب', 'دافئ'],
  ),
  Trip(
    title: 'أ',
    video: 'images/الالف.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ب',
    video: 'images/الباء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ت',
    video: 'images/التاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ث',
    video: 'images/الثاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ج',
    video: 'images/الجيم.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ح',
    video: 'images/الحاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'خ',
    video: 'images/الخاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'د',
    video: 'images/الدال.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ذ',
    video: 'images/الذال.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ر',
    video: 'images/ر.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ز',
    video: 'images/الزين.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'س',
    video: 'images/السين.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ش',
    video: 'images/الشين.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ص',
    video: 'images/الصاد.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ض',
    video: 'images/الضاد.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ط',
    video: 'images/الطاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ظ',
    video: 'images/ظ.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ع',
    video: 'images/العين.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'غ',
    video: 'images/الغين.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ف',
    video: 'images/الفاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ق',
    video: 'images/القاف.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ك',
    video: 'images/الكاف.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ل',
    video: 'images/اللام.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'م',
    video: 'images/الميم.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ن',
    video: 'images/النون.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ه',
    video: 'images/الهاء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'و',
    video: 'images/الواو.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
  Trip(
    title: 'ي',
    video: 'images/الياء.gif',
    categories: 'alpha',
    liste: ['', '', ''],
  ),
];
