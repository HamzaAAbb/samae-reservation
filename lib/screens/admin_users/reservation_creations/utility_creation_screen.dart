import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:untitled/screens/regular_users/creating_reservation_screens/loading_screen_utilities.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';

class UtilityCreationScreen extends StatefulWidget {
  const UtilityCreationScreen({super.key});

  @override
  State<UtilityCreationScreen> createState() => _UtilityCreationScreenState();
}

class _UtilityCreationScreenState extends State<UtilityCreationScreen> {
  DateTime _startDate = DateTime.now();
  DateTime _finishDate = DateTime.now().add(const Duration(days: 1));
  String userDocID = '';
  String userEmail = '';
  String userName = '';
  bool userEmailIsValid = false;

  String displayStringFromDateTime(DateTime date) =>
      '${date.day}-${date.month}-${date.year}    ';

  String _demandTitle = '';
  String _description = '';
  String _inputWarningMessage = '';

  Future<bool> _checkInput() async{

    if (_demandTitle == ''){
      setState(() {
        _inputWarningMessage = 'المرجو ملء خانة سبب الطلب';
      });
      return false;
    }

    await testUserEmailExist();
    if (!userEmailIsValid) {
      setState(() {
        _inputWarningMessage = (userEmail != '')
            ? ' البريد الإلكتروني لصاحب(ة) الطلب لا يوافق أحد مستخدمي التطبيق، المرجو التحقق من صحته'
            : 'المرجو ملء خانة البريد الإلكتروني لصاحب(ة) الطلب ';
      });
      return false;
    }

    if (_description == ''){
      setState(() {
        _inputWarningMessage = 'المرجو ملء خانة تفاصيل الطلب';
      });
      return false;
    }
    if (_startDate.year == _finishDate.year && _startDate.month == _finishDate.month && _startDate.day == _finishDate.day){
      setState(() {
        _inputWarningMessage = 'موعد النهاية يجب أن يكون قبل موعد البداية';
      });
      return false;
    }

    return true;
  }

  void _showFailingPopupMessage(
      BuildContext context, double height, double width) {
    double textSize = 18;
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Container(
              height: height * 0.35,
              //padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: 90,
                    padding: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFCE214A), width: 1.5),
                      color: Colors.white,
                    ),
                    child: Image.asset(
                      "assets/images/22.png",
                      width: 80,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "تنبيه",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize),
                          )
                        ],
                      ),
                      const SizedBox(height: 7.5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "فشل في إرسال الطلب",
                            style: TextStyle(
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: textSize),
                          )
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            width: width * 0.6,
                            decoration: BoxDecoration(
                              color: const Color(0xFFCE214A),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              "رجوع",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: textSize),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future _userClickedOnNext(BuildContext context, double width, double height) async{
    setState(() {
      _inputWarningMessage = '';
    });
    if(await _checkInput()){
      if (mounted) {
        double textSize = 18;
        showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Container(
                  height: height * 0.4,
                  //padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        width: 90,
                        padding: const EdgeInsets.only(bottom: 5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xFF0172B2), width: 1.5),
                          color: Colors.white,
                        ),
                        child: Image.asset(
                          "assets/images/20.png",
                          width: 80,
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "سيتم إرسال طلبكم",
                                style: TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: textSize),
                              )
                            ],
                          ),
                          const SizedBox(height: 7.5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "المرجو التأكد من صحة المعلومات",
                                style: TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: textSize),
                              )
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                width: width * 0.315,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  "رجوع",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: textSize),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                _userClickedOnConfirm(context, width, height);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                width: width * 0.3,
                                decoration: BoxDecoration(
                                    color: const Color(0xFF0172B2),
                                    borderRadius: BorderRadius.circular(14)),
                                child: Text(
                                  "تأكيد",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: textSize),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            });
      }
    }
  }


  void _userClickedOnConfirm(BuildContext context, double width, double height) {
    Navigator.pop(context);
    _showFailingPopupMessage(context, height, width);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LoadingScreenUtilities(title: _demandTitle, finishDateTime: _finishDate, startDateTime: _startDate, docId: userDocID, description: _description, userName: userName, demandAccepted: true, email: userEmail,)));
  }


  bool _textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  Future testUserEmailExist() async {
    if (userEmail == '') {
      setState(() {
        userEmailIsValid = false;
      });
      return;
    }
    final data = await ReservationCreation.userWithEmailExists(userEmail);
    bool result = data['userExists'] as bool;
    setState(() {
      userEmailIsValid = result;
      userDocID = data['docID'];
      userName = data['name'];
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 75),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "موضوع الطلبية",
                        style: TextStyle(
                          fontFamily: "Amiri",
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: TextFormField(
                      textDirection: (_textFieldIsArabic(_demandTitle)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (_textFieldIsArabic(_demandTitle))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "مثال: أغراض متنوعة",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          _demandTitle = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "صاحب(ة) الطلب",
                        style: TextStyle(
                          fontFamily: "Amiri",
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: TextFormField(
                      textDirection: (_textFieldIsArabic(userEmail)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (_textFieldIsArabic(userEmail))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Example : prénom.nom@samae.ma",
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          userEmail = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تاريخ الإستلام",
                        style: TextStyle(
                          fontFamily: "Amiri",
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  GestureDetector(
                    onTap: () async {
                      final DateTime? selectedDate = await showDatePicker(
                        context: context,
                        locale: const Locale('fr'),
                        initialDate: _startDate,
                        firstDate: DateTime.now(),
                        lastDate:
                        DateTime.now().add(const Duration(days: 500)),
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                                colorScheme: ColorScheme.fromSwatch(
                                  primarySwatch: const MaterialColor(
                                      0xFF0172B2,
                                      <int, Color>{
                                        50 : Color.fromRGBO(1, 114, 178, 0.05),
                                        100 : Color.fromRGBO(1, 114, 178, 0.1),
                                        200 : Color.fromRGBO(1, 114, 178, 0.2),
                                        300 : Color.fromRGBO(1, 114, 178, 0.3),
                                        400 : Color.fromRGBO(1, 114, 178, 0.4),
                                        500 : Color.fromRGBO(1, 114, 178, 0.5),
                                        600 : Color.fromRGBO(1, 114, 178, 0.6),
                                        700 : Color.fromRGBO(1, 114, 178, 0.7),
                                        800 : Color.fromRGBO(1, 114, 178, 0.8),
                                        900 : Color.fromRGBO(1, 114, 178, 0.9),
                                      }
                                  ),
                                )
                            ),
                            child: child!,
                          );
                        },);
                      if (selectedDate != null){
                        setState(() {
                          _startDate = selectedDate;
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 10),
                      decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: const Color(0xFF0172B2),
                          ),
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(displayStringFromDateTime(_startDate)),
                          const Icon(
                            Icons.calendar_month,
                            size: 20,
                            color: Color(0xFF0172B2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تاريخ الإرجاع",
                        style: TextStyle(
                          fontFamily: "Amiri",
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  GestureDetector(
                    onTap: () async {
                      final DateTime? selectedDate = await showDatePicker(
                        context: context,
                        locale: const Locale('fr'),
                        initialDate: _finishDate,
                        firstDate: DateTime.now(),
                        lastDate:
                        DateTime.now().add(const Duration(days: 500)),
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                                colorScheme: ColorScheme.fromSwatch(
                                  primarySwatch: const MaterialColor(
                                      0xFF0172B2,
                                      <int, Color>{
                                        50 : Color.fromRGBO(1, 114, 178, 0.05),
                                        100 : Color.fromRGBO(1, 114, 178, 0.1),
                                        200 : Color.fromRGBO(1, 114, 178, 0.2),
                                        300 : Color.fromRGBO(1, 114, 178, 0.3),
                                        400 : Color.fromRGBO(1, 114, 178, 0.4),
                                        500 : Color.fromRGBO(1, 114, 178, 0.5),
                                        600 : Color.fromRGBO(1, 114, 178, 0.6),
                                        700 : Color.fromRGBO(1, 114, 178, 0.7),
                                        800 : Color.fromRGBO(1, 114, 178, 0.8),
                                        900 : Color.fromRGBO(1, 114, 178, 0.9),
                                      }
                                  ),
                                )
                            ),
                            child: child!,
                          );
                        },);
                      if (selectedDate != null){
                        setState(() {
                          _finishDate = selectedDate;
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 10),
                      decoration: BoxDecoration(
                          border: Border.all(
                            width: 1.5,
                            color: const Color(0xFF0172B2),
                          ),
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(displayStringFromDateTime(_finishDate)),
                          const Icon(Icons.calendar_month,
                              size: 20, color: Color(0xFF0172B2)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تفاصيل الطلب",
                        style: TextStyle(
                          fontFamily: "Amiri",
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1.75,
                            blurRadius: 3,
                            offset: const Offset(0, 1.5)),
                      ],
                    ),
                    child: TextFormField(
                      minLines: 5,
                      maxLines: 5,
                      textDirection: (_textFieldIsArabic(_description)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (_textFieldIsArabic(_description))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: '...،' + 'مثال: أغطية، ألعاب' + '\n' + 'المرجو تحديد ساعة الاستلام في التعليق ',
                        hintStyle: TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          _description = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: 0.05 * height - 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Expanded(child: Text(
                        _inputWarningMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.red,
                          fontFamily: "Amiri",
                          fontSize: 16,
                        ),
                      ))
                    ],
                  ),
                  GestureDetector(
                    onTap: (){
                      _userClickedOnNext(context, width, height);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      margin: const EdgeInsets.fromLTRB(25, 2.5, 25, 0),
                      decoration: BoxDecoration(
                          image: const DecorationImage(
                              image: AssetImage("assets/images/12.png"),
                              fit: BoxFit.fill),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'التالي',
                            style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                                fontSize: 20),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "حجز طلبية",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Amiri",
                        fontSize: 22.5),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
