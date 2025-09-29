import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:untitled/screens/admin_users/reservation_creations/choosing_room_long_reservation.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/loading_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';

class SecondScreenLongReservationCreation extends StatefulWidget {
  const SecondScreenLongReservationCreation({
    super.key,
    required this.eventTitle,
    required this.guestNumber,
    required this.comment,
    required this.guests,
    required this.needKitchen,
    required this.needTelevision,
    required this.userDocID,
    required this.userName,
    required this.companionName,
    required this.companionDocID,
    required this.listOfReservationInformation,
    required this.companionEmail,
    required this.userEmail,
  });
  final String eventTitle;
  final String comment;
  final int guestNumber;
  final Guests guests;
  final bool needKitchen;
  final bool needTelevision;
  final String userDocID;
  final String userName;
  final String companionDocID;
  final String companionName;
  final List<ReservationInformation> listOfReservationInformation;
  final String userEmail;
  final String companionEmail;

  @override
  State<SecondScreenLongReservationCreation> createState() =>
      _SecondScreenLongReservationCreationState();
}

class _SecondScreenLongReservationCreationState
    extends State<SecondScreenLongReservationCreation> {
  DateTime startDate = DateTime.now();
  DateTime finishDate = DateTime.now().add(const Duration(days: 1));

  TimeSelected startTimeOfDay = TimeSelected.Morning;
  TimeSelected finishTimeOfDay = TimeSelected.Morning;

  late String eventTitle;
  late String comment;
  late String companionEmail;
  late int guestNumber;
  late Guests guests;
  late bool needKitchen;
  late bool needTelevision;

  @override
  void initState() {
    super.initState();
    eventTitle = widget.eventTitle;
    comment = widget.comment;
    guestNumber = widget.guestNumber;
    guests = widget.guests;
    needKitchen = widget.needKitchen;
    needTelevision = widget.needTelevision;
  }

  /*
  void _userClickedOnNext(BuildContext context, double height, double width) {
    setState(() {
      _inputWarningMessage = '';
    });
    if (_checkInput()){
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

  void _userClickedOnConfirm(
      BuildContext context, double width, double height) {
    Navigator.pop(context);
    _showFailingPopupMessage(context, height, width);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LoadingScreen(
              userDocID: widget.userDocID,
              startDateTime: startDate,
              finishDateTime: finishDate,
              startTimeOfDay: ReservationCreation.getIntegerFromTimeSelected(
                  startTimeOfDay),
              finishTimeOfDay: ReservationCreation.getIntegerFromTimeSelected(
                  finishTimeOfDay),
              needKitchen: needKitchen,
              needProjectorScreen: needTelevision,
              guestNature: ReservationCreation.getIntegerFromGuests(guests),
              numberOfGuests: guestNumber,
              title: eventTitle,
              comment: comment,
              userName: widget.userName,
              companionName: widget.companionName,
              companionDocID: widget.companionDocID,
            )));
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
*/


  void _userClickedOnNext(){
    setState(() {
      _inputWarningMessage = '';
    });
    if (_checkInput()){
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ChoosingRoomLongReservation(
                userDocID: widget.userDocID,
                startDateTime: startDate,
                finishDateTime: finishDate,
                startTimeOfDay:
                ReservationCreation.getIntegerFromTimeSelected(
                    startTimeOfDay),
                finishTimeOfDay:
                ReservationCreation.getIntegerFromTimeSelected(
                    finishTimeOfDay),
                needKitchen: needKitchen,
                needProjectorScreen: needTelevision,
                guestNature:
                ReservationCreation.getIntegerFromGuests(guests),
                numberOfGuests: widget.guestNumber,
                title: widget.eventTitle,
                comment: widget.comment,
                userName: widget.userName,
                companionDocID: widget.companionDocID,
                companionName: widget.companionName,
                listOfReservationInformation:
                widget.listOfReservationInformation,
                companionEmail: widget.companionEmail,
                userEmail: widget.userEmail,
              )));
    }
  }


  List<DropdownMenuItem<String>> dropdownMenuItems = const [
    DropdownMenuItem(
      value: 'morning',
      child: Text('الصباح', style: TextStyle(fontFamily: "Amiri")),
    ),
    DropdownMenuItem(
      value: 'afternoon',
      child: Text('الظهر', style: TextStyle(fontFamily: "Amiri")),
    ),
    DropdownMenuItem(
      value: 'evening',
      child: Text('العصر', style: TextStyle(fontFamily: "Amiri")),
    ),
    DropdownMenuItem(
      value: 'night',
      child: Text('الليل', style: TextStyle(fontFamily: "Amiri")),
    ),
  ];
  String displayStringFromDateTime(DateTime date) =>
      '${date.day}-${date.month}-${date.year}    ';


  String _inputWarningMessage = '';

  bool _checkInput() {

    int getIntegerFromTimeSelected(TimeSelected timeSelected) {
      if (timeSelected == TimeSelected.Morning) {
        return 0;
      } else if (timeSelected == TimeSelected.Afternoon) {
        return 1;
      } else if (timeSelected == TimeSelected.Evening) {
        return 2;
      } else {
        return 3;
      }
    }
    if (finishDate.isBefore(startDate)){
      setState(() {
        _inputWarningMessage = 'موعد النهاية يجب أن يكون قبل موعد البداية';
      });
      return false;
    }
    if (startDate.year == finishDate.year && startDate.month == finishDate.month && startDate.day == finishDate.day && (getIntegerFromTimeSelected(finishTimeOfDay) - getIntegerFromTimeSelected(startTimeOfDay) <= 0)){
      setState(() {
        _inputWarningMessage = 'موعد النهاية يجب أن يكون قبل موعد البداية';
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Expanded(child: Text(
                    _inputWarningMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontFamily: "Amiri"
                    ),
                  ))],
                ),
                const SizedBox(height: 2.5),
                GestureDetector(
                  onTap: () {
                    _userClickedOnNext();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    margin: const EdgeInsets.symmetric(horizontal: 25),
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
                const SizedBox(height: 50)
              ],
            ),
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 75),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "من",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            isExpanded: true,
                            items: dropdownMenuItems,
                            value: timeSelectedToString[startTimeOfDay],
                            onChanged: (value) {
                              setState(() {
                                if (value != null) {
                                  startTimeOfDay = stringToTimeSelected[value]!;
                                }
                              });
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 50,
                              width: 110,
                              padding:
                              const EdgeInsets.only(left: 14, right: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: const Color(0xFF0172B2), width: 1.5),
                                color: Colors.white,
                              ),
                              elevation: 0,
                            ),
                            iconStyleData: const IconStyleData(
                              icon: Icon(
                                Icons.arrow_drop_down,
                              ),
                              iconSize: 20,
                            ),
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 200,
                              width: 110,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                              ),
                              offset: const Offset(0, -5),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.only(left: 14, right: 14),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          final DateTime? selectedDate = await showDatePicker(
                            context: context,
                            locale: const Locale('fr'),
                            initialDate: startDate,
                            firstDate: DateTime.now(),
                            lastDate:
                            DateTime.now().add(const Duration(days: 500)),
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.dark().copyWith(
                                    colorScheme: ColorScheme.fromSwatch(
                                      primarySwatch: const MaterialColor(
                                          0xFF0172B2, <int, Color>{
                                        50: Color.fromRGBO(1, 114, 178, 0.05),
                                        100: Color.fromRGBO(1, 114, 178, 0.1),
                                        200: Color.fromRGBO(1, 114, 178, 0.2),
                                        300: Color.fromRGBO(1, 114, 178, 0.3),
                                        400: Color.fromRGBO(1, 114, 178, 0.4),
                                        500: Color.fromRGBO(1, 114, 178, 0.5),
                                        600: Color.fromRGBO(1, 114, 178, 0.6),
                                        700: Color.fromRGBO(1, 114, 178, 0.7),
                                        800: Color.fromRGBO(1, 114, 178, 0.8),
                                        900: Color.fromRGBO(1, 114, 178, 0.9),
                                      }),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (selectedDate != null) {
                            setState(() {
                              startDate = selectedDate;
                            });
                          }
                        },
                        child: Container(
                          height: 50,
                          padding:
                          EdgeInsets.fromLTRB(0.15 * width, 10, 15, 10),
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
                              Text(displayStringFromDateTime(startDate)),
                              const Icon(
                                Icons.calendar_month,
                                size: 20,
                                color: Color(0xFF0172B2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "إلى",
                        style: TextStyle(
                            fontFamily: "Amiri",
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            isExpanded: true,
                            items: dropdownMenuItems,
                            value: timeSelectedToString[finishTimeOfDay],
                            onChanged: (value) {
                              setState(() {
                                if (value != null) {
                                  finishTimeOfDay =
                                  stringToTimeSelected[value]!;
                                }
                              });
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 50,
                              width: 110,
                              padding:
                              const EdgeInsets.only(left: 14, right: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: const Color(0xFF0172B2), width: 1.5),
                                color: Colors.white,
                              ),
                              elevation: 0,
                            ),
                            iconStyleData: const IconStyleData(
                              icon: Icon(
                                Icons.arrow_drop_down,
                              ),
                              iconSize: 20,
                            ),
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 200,
                              width: 110,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                              ),
                              offset: const Offset(0, -5),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.only(left: 14, right: 14),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          final DateTime? selectedDate = await showDatePicker(
                            context: context,
                            locale: const Locale('fr'),
                            initialDate: finishDate,
                            firstDate: DateTime.now(),
                            lastDate:
                            DateTime.now().add(const Duration(days: 500)),
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.dark().copyWith(
                                    colorScheme: ColorScheme.fromSwatch(
                                      primarySwatch: const MaterialColor(
                                          0xFF0172B2, <int, Color>{
                                        50: Color.fromRGBO(1, 114, 178, 0.05),
                                        100: Color.fromRGBO(1, 114, 178, 0.1),
                                        200: Color.fromRGBO(1, 114, 178, 0.2),
                                        300: Color.fromRGBO(1, 114, 178, 0.3),
                                        400: Color.fromRGBO(1, 114, 178, 0.4),
                                        500: Color.fromRGBO(1, 114, 178, 0.5),
                                        600: Color.fromRGBO(1, 114, 178, 0.6),
                                        700: Color.fromRGBO(1, 114, 178, 0.7),
                                        800: Color.fromRGBO(1, 114, 178, 0.8),
                                        900: Color.fromRGBO(1, 114, 178, 0.9),
                                      }),
                                    )),
                                child: child!,
                              );
                            },
                          );
                          if (selectedDate != null) {
                            setState(() {
                              finishDate = selectedDate;
                            });
                          }
                        },
                        child: Container(
                          height: 50,
                          padding:
                          EdgeInsets.fromLTRB(0.15 * width, 10, 15, 10),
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
                              Text(displayStringFromDateTime(finishDate)),
                              const Icon(
                                Icons.calendar_month,
                                size: 20,
                                color: Color(0xFF0172B2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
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
                    "حجز موعد",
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
