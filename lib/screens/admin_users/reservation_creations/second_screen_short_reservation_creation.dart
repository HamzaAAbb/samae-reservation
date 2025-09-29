import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:untitled/screens/admin_users/reservation_creations/choosing_room_short_reservation.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/loading_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/networking/reservation_management/reservation_creation.dart';

class SecondScreenShortReservationCreation extends StatefulWidget {
  const SecondScreenShortReservationCreation({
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
  State<SecondScreenShortReservationCreation> createState() =>
      _SecondScreenShortReservationCreationState();
}

class _SecondScreenShortReservationCreationState
    extends State<SecondScreenShortReservationCreation> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late String _eventTitle;
  late String _comment;
  late int _guestNumber;
  late Guests guests;
  late bool needKitchen;
  late bool needTelevision;

  TimeSelected timeSelected = TimeSelected.NotSelected;


/*
  void _userClickedOnConfirm(BuildContext context, double width, double height) {
    Navigator.pop(context);
    _showFailingPopupMessage(context, height, width);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LoadingScreen(
              userDocID: widget.userDocID,
              startDateTime: _selectedDay!,
              finishDateTime: _selectedDay!,
              startTimeOfDay: ReservationCreation.getIntegerFromTimeSelected(timeSelected),
              finishTimeOfDay: ReservationCreation.getIntegerFromTimeSelected(timeSelected),
              needKitchen: needKitchen,
              needProjectorScreen: needTelevision,
              guestNature: ReservationCreation.getIntegerFromGuests(guests),
              numberOfGuests: _guestNumber,
              title: _eventTitle,
              comment: _comment,
              userName: widget.userName,
              companionDocID: widget.companionDocID,
              companionName: widget.companionName,
            )));
  }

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
  }*/

  void _userClickedOnNext(){
    setState(() {
      _inputWarningMessage = '';
    });
    if (_checkInput()){
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ChoosingRoomShortReservation(
                    userDocID: widget.userDocID,
                    startDateTime: _selectedDay!,
                    finishDateTime: _selectedDay!,
                    startTimeOfDay:
                        ReservationCreation.getIntegerFromTimeSelected(
                            timeSelected),
                    finishTimeOfDay:
                        ReservationCreation.getIntegerFromTimeSelected(
                            timeSelected),
                    needKitchen: needKitchen,
                    needProjectorScreen: needTelevision,
                    guestNature:
                        ReservationCreation.getIntegerFromGuests(guests),
                    numberOfGuests: _guestNumber,
                    title: _eventTitle,
                    comment: _comment,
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

  @override
  void initState() {
    super.initState();
    _eventTitle = widget.eventTitle;
    _comment = widget.comment;
    _guestNumber = widget.guestNumber;
    guests = widget.guests;
    needKitchen = widget.needKitchen;
    needTelevision = widget.needTelevision;
  }

  String _inputWarningMessage = '';

  bool _checkInput(){
    if (_selectedDay == null){
      setState(() {
        _inputWarningMessage = 'المرجو اختيار موعد';
      });
      return false;
    }
    if (timeSelected == TimeSelected.NotSelected){
      setState(() {
        _inputWarningMessage = 'المرجو اختيار وقت في اليوم';
      });
      return false;
    }
    return true;
  }


  @override
  Widget build(BuildContext context) {
    TextStyle regularTS = const TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );
    TextStyle selectedTS = const TextStyle(
        color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 65),
                  Container(
                      height: 392,
                      margin: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1.75,
                              blurRadius: 3,
                              offset: const Offset(0, 1.5)),
                        ],
                      ),
                      child: TableCalendar(
                        locale: 'fr\_FR',
                        firstDay: DateTime.now(),
                        lastDay: DateTime.now().add(const Duration(days: 500)),
                        calendarStyle: CalendarStyle(
                          defaultTextStyle: regularTS,
                          weekendTextStyle: regularTS,
                          todayDecoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.rectangle,
                          ),
                          selectedDecoration: const BoxDecoration(
                            color: Color(0xFF0172B2),
                            shape: BoxShape.circle,
                          ),
                          todayTextStyle: regularTS,
                          selectedTextStyle: selectedTS,
                        ),
                        calendarFormat: CalendarFormat.month,
                        focusedDay: _focusedDay,
                        selectedDayPredicate: (day) {
                          return isSameDay(_selectedDay, day);
                        },
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        },
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                        ),
                      )),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Afternoon;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 25, right: 15),
                            padding: (timeSelected == TimeSelected.Afternoon)
                                ? const EdgeInsets.fromLTRB(0, 15, 10, 15)
                                : const EdgeInsets.fromLTRB(0, 17, 12, 17),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xFF001645),
                                width: (timeSelected == TimeSelected.Afternoon)
                                    ? 3
                                    : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  'بعد الزوال',
                                  style: TextStyle(
                                      fontFamily: "Amiri",
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 15),
                                Image.asset(
                                  "assets/images/16.png",
                                  width: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Morning;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 25, left: 15),
                            padding: (timeSelected == TimeSelected.Morning)
                                ? const EdgeInsets.fromLTRB(0, 15, 9.5, 15)
                                : const EdgeInsets.fromLTRB(0, 17, 11.5, 17),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xFF001645),
                                width: (timeSelected == TimeSelected.Morning)
                                    ? 3
                                    : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  'الصباح',
                                  style: TextStyle(
                                      fontFamily: "Amiri",
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 15),
                                Image.asset(
                                  "assets/images/17.png",
                                  width: 25,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Night;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 25, right: 15),
                            padding: (timeSelected == TimeSelected.Night)
                                ? const EdgeInsets.fromLTRB(0, 13, 9.5, 13)
                                : const EdgeInsets.fromLTRB(0, 15, 11.5, 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xFF001645),
                                width:
                                (timeSelected == TimeSelected.Night) ? 3 : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  'الليل',
                                  style: TextStyle(
                                      fontFamily: "Amiri",
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 15),
                                Image.asset(
                                  "assets/images/18.png",
                                  width: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Evening;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 25, left: 15),
                            padding: (timeSelected == TimeSelected.Evening)
                                ? const EdgeInsets.fromLTRB(0, 13, 9.5, 13)
                                : const EdgeInsets.fromLTRB(0, 15, 11.5, 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: const Color(0xFF001645),
                                width: (timeSelected == TimeSelected.Evening)
                                    ? 3
                                    : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  'المساء',
                                  style: TextStyle(
                                      fontFamily: "Amiri",
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 15),
                                Image.asset(
                                  "assets/images/19.png",
                                  width: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30),
                      Expanded(
                        child: Text(
                          _inputWarningMessage,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                              fontFamily: "Amiri"
                          ),
                        ),
                      ),
                    ],
                  ),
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
