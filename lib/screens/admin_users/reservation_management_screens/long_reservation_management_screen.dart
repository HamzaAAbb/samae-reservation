import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/loading_screen_reservation_update.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';
import 'package:intl/intl.dart' as intl;

class LongReservationManagementScreenForProcessingOrders
    extends StatefulWidget {
  LongReservationManagementScreenForProcessingOrders({
    super.key,
    required this.currentReservation,
    required this.listOfReservationInformation,
    required this.reservationDocID,
  });

  final Reservation currentReservation;
  final String reservationDocID;
  final List<ReservationInformation> listOfReservationInformation;


  @override
  State<LongReservationManagementScreenForProcessingOrders> createState() =>
      _LongReservationManagementScreenForProcessingOrdersState();
}

class _LongReservationManagementScreenForProcessingOrdersState
    extends State<LongReservationManagementScreenForProcessingOrders> {
  late Reservation _currentReservation;
  bool textFieldIsArabic(String text) {
    if (text == '') {
      return true;
    }
    return intl.Bidi.detectRtlDirectionality(text);
  }

  String adminComment = '';

  /*
  void testFunction() {



    Reservation reservation1 = Reservation(
        dateOfReservation: DateTime(2024, 6, 23),
        reservationState: currentReservation.reservationState,
        needKitchen: currentReservation.needKitchen,
        needProjectorScreen: currentReservation.needProjectorScreen,
        assignedRooms: currentReservation.assignedRooms,
        finishTimeOfDay: TimeSelected.Evening,
        startTimeOfDay: TimeSelected.Morning,
        finishDate: DateTime(2024, 6, 24),
        title: currentReservation.title,
        number0fAttendees: currentReservation.number0fAttendees,
        userComment: currentReservation.userComment,
        userName: currentReservation.userName,
        companionName: currentReservation.companionName,
        companionDocID: currentReservation.companionDocID,
        userDocID: currentReservation.userDocID);




    Reservation reservation2 = Reservation(
        dateOfReservation: DateTime(2024, 6, 24),
        reservationState: currentReservation.reservationState,
        needKitchen: currentReservation.needKitchen,
        needProjectorScreen: currentReservation.needProjectorScreen,
        assignedRooms: currentReservation.assignedRooms,
        finishTimeOfDay: TimeSelected.Evening,
        startTimeOfDay: TimeSelected.Night,
        finishDate: DateTime(2024, 6, 27),
        title: currentReservation.title,
        number0fAttendees: currentReservation.number0fAttendees,
        userComment: currentReservation.userComment,
        userName: currentReservation.userName,
        companionName: currentReservation.companionName,
        companionDocID: currentReservation.companionDocID,
        userDocID: currentReservation.userDocID);


    //print(reservation2.timesAreOverlapping(reservation1));
    print(areReservationsOverlapping(reservation1, reservation2));
  }
*/
  bool areReservationsOverlapping(Reservation r1, Reservation r2) {
    bool isSameDate(DateTime date1, DateTime date2) {
      return date1.year == date2.year &&
          date1.month == date2.month &&
          date1.day == date2.day;
    }

    bool isBefore(DateTime date1, DateTime date2) {
      if (date1.year < date2.year) return true;
      if (date1.year > date2.year) return false;

      if (date1.month < date2.month) return true;
      if (date1.month > date2.month) return false;

      if (date1.day < date2.day) return true;
      return false;
    }

    if (isBefore(r1.finishDate, r2.dateOfReservation) || isBefore(r2.finishDate, r1.dateOfReservation)) {
      return false;
    }


    if (isSameDate(r1.finishDate, r2.dateOfReservation)){
      return (r1.finishTimeOfDay.index >= r2.startTimeOfDay.index);
    }

    if (isSameDate(r2.finishDate, r1.dateOfReservation)){
      return (r2.finishTimeOfDay.index >= r1.startTimeOfDay.index);
    }

    if (isSameDate(r1.dateOfReservation, r2.dateOfReservation) ||
        isSameDate(r1.finishDate, r2.finishDate)) { 

      if (r1.finishTimeOfDay.index < r2.startTimeOfDay.index || r2.finishTimeOfDay.index < r1.startTimeOfDay.index) {
        return false;
      }

      return true;
    }

    return true;
  }

  void userClickedOnNext(BuildContext context, double height, double width, bool demandAccepted) {
    setState(() {
      _inputWarningMessage = '';
    });
    if (demandAccepted){
      if (!_checkInput()) return;
    }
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
                            (demandAccepted)
                                ? 'سيتم تأكيد الطلب'
                                : 'سيتم رفض الطلب',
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
                            userClickedOnConfirm(context, width, height, demandAccepted);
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

  void userClickedOnConfirm(BuildContext context, double width, double height, bool demandAccepted) {
    Navigator.pop(context);
    showFailingPopupMessage(context, height, width);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LoadingScreenReservationUpdate(
                  docID: widget.reservationDocID,
                  newReservation: _currentReservation,
              demandAccepted: demandAccepted,
                )));
  }

  void showFailingPopupMessage(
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

  String displayStringFromDateTime(DateTime date) =>
      '${date.day}-${date.month}-${date.year}    ';

  void userClickedOnRoom(Room selectedRoom, double height) {
    bool roomIsAlreadyOccupied =
        alreadyOccupiedRoom().roomIsOccupied(selectedRoom);
    if (!roomIsAlreadyOccupied) {
      setState(() {
        _currentReservation.assignedRooms.changeStateOfRoom(selectedRoom);
      });
    }
  }


  AssignedRooms alreadyOccupiedRoom(){
    AssignedRooms result = AssignedRooms();

    for (ReservationInformation reservationInformation in widget.listOfReservationInformation){
      if (reservationInformation.docID != widget.reservationDocID && reservationInformation.reservation.reservationState == ReservationState.Accepted && areReservationsOverlapping(_currentReservation, reservationInformation.reservation)){
        if (reservationInformation.reservation.assignedRooms.firstFloorFirstRoom){
          result.firstFloorFirstRoom = true;
        }
        if (reservationInformation.reservation.assignedRooms.firstFloorSecondRoom){
          result.firstFloorSecondRoom = true;
        }
        if (reservationInformation.reservation.assignedRooms.secondFloorFirstRoom){
          result.secondFloorFirstRoom = true;
        }
        if (reservationInformation.reservation.assignedRooms.secondFloorSecondRoom){
          result.secondFloorSecondRoom = true;
        }
        if (reservationInformation.reservation.assignedRooms.thirdFloorFirstRoom){
          result.thirdFloorFirstRoom = true;
        }
        if (reservationInformation.reservation.assignedRooms.thirdFloorSecondRoom){
          result.thirdFloorSecondRoom = true;
        }
      }
    }

    return result;
  }

  @override
  void initState() {
    super.initState();
    _currentReservation = widget.currentReservation;
  }

  String _inputWarningMessage = '';

  bool _checkInput() {
    if (_currentReservation.assignedRooms.allRoomsUnoccupied()){
      setState(() {
        _inputWarningMessage = 'المرجو اختيار غرفة واحدة على الأقل لقبول الطلب';
      });
      return false;
    }
    return true;
  }

  String _getImagePath(){
    if (_currentReservation.guests == Guests.Women){
      return "assets/images/13.png";
    } else if (_currentReservation.guests == Guests.Men){
      return "assets/images/14.png";
    } else {
      return "assets/images/15.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    BoxDecoration alreadyOccupiedRoomBoxDecoration = BoxDecoration(
      color: const Color(0xFFCE214A),
      border: Border.all(color: const Color(0xFFCE214A), width: 1.5),
    );

    BoxDecoration unselectedRoomBoxDecoration = BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFF0172B2), width: 1.5),
    );

    BoxDecoration selectedRoomBoxDecoration = BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFF01456C), width: 3),
    );

    Map<ReservationState, Color> boxColor = {
      ReservationState.Processing: const Color(0xFFB2AB01),
      ReservationState.Accepted: const Color(0xFF01B233),
      ReservationState.Rejected: const Color(0xFFB20101),
    };

    Map<ReservationState, String> reservationStateString = {
      ReservationState.Processing: "قيد المعالجة",
      ReservationState.Accepted: "مقبول",
      ReservationState.Rejected: "مرفوض",
    };

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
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
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          width: width * 0.25,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: boxColor[
                                _currentReservation.reservationState]),
                          child: Text(
                            textAlign: TextAlign.center,
                            reservationStateString[
                                _currentReservation.reservationState]!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Amiri",
                                fontSize: 16),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  _currentReservation.title,
                                  style: const TextStyle(
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "${_currentReservation.number0fAttendees.toString()} ",
                                      style: const TextStyle(
                                        fontSize: 16,
                                      ),
                                    ),
                                    const Icon(Icons.people_outline_outlined,
                                        size: 18)
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 1.5,
                                    offset: const Offset(1, 2.5),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                _getImagePath(),
                                width: 60,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (_currentReservation.dateOfReservation.day ==
                          _currentReservation.finishDate.day &&
                      _currentReservation.dateOfReservation.month ==
                          _currentReservation.finishDate.month &&
                      _currentReservation.dateOfReservation.year ==
                          _currentReservation.finishDate.year)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 1,
                            child: SizedBox(),
                          ),
                          const SizedBox(width: 12.5),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      _currentReservation.dateOfReservation)),
                                  const Icon(
                                    Icons.calendar_month,
                                    size: 20,
                                    color: Color(0xFF0172B2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12.5),
                          const Expanded(
                            flex: 1,
                            child: SizedBox(),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      _currentReservation.finishDate)),
                                  const Icon(
                                    Icons.calendar_month,
                                    size: 20,
                                    color: Color(0xFF0172B2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 25),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 10, bottom: 10, right: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 1.5,
                                    color: const Color(0xFF0172B2),
                                  ),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(displayStringFromDateTime(
                                      _currentReservation.dateOfReservation)),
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
                    ),
                  const SizedBox(height: 15),
                  if (_currentReservation.isALongReservation())
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFFC9984E)),
                              child: Text(
                                timeSelectedToArabicString[
                                    _currentReservation.finishTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 25),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFF5CBF78)),
                              child: Text(
                                timeSelectedToArabicString[
                                    _currentReservation.startTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Row(
                        children: [
                          const Expanded(
                            child: SizedBox(),
                          ),
                          const SizedBox(width: 12.5),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: const Color(0xFF5CBF78)),
                              child: Text(
                                timeSelectedToArabicString[
                                    _currentReservation.startTimeOfDay]!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12.5),
                          const Expanded(
                            child: SizedBox(),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 25),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "صاحب(ة) الطلب",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        _currentReservation.userName,
                        textAlign: TextAlign.right,
                        style:
                            const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "المرافق(ة)",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (_currentReservation.companionName == '')
                            ? 'لا يوجد مرافق لهذا الطلب'
                            : _currentReservation.companionName,
                        textAlign: TextAlign.right,
                        style:
                            const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: _currentReservation.isALongReservation(),
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !_currentReservation.isALongReservation(),
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "لقاء مطول",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: _currentReservation.needKitchen,
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !_currentReservation.needKitchen,
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى المطبخ",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Checkbox(
                          value: _currentReservation.needProjectorScreen,
                          activeColor: checkBoxColor,
                          splashRadius: 0,
                          onChanged: (value){
                            //do nothing
                          },
                        ),
                      ),
                      /*
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: FlutterSwitch(
                          padding: 1.5,
                          borderRadius: 16,
                          activeToggleColor: const Color(0xFF699BF7),
                          inactiveColor: const Color(0xFF699BF7),
                          activeColor: Colors.white,
                          switchBorder: Border.all(
                              color: const Color(0xFF699BF7), width: 3),
                          width: 45,
                          height: 25,
                          toggleSize: 20,
                          value: !_currentReservation.needProjectorScreen,
                          onToggle: (value) {},
                        ),
                      ),

                       */
                      const Padding(
                        padding: EdgeInsets.only(right: 25),
                        child: Text(
                          "الحاجة إلى شاشة العرض",
                          style: TextStyle(
                              fontFamily: "Amiri",
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 35),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 20),
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 1.5,
                            offset: const Offset(0.25, 0.5),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 1, roomNumber: 2),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .firstFloorSecondRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom()
                                          .firstFloorSecondRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .firstFloorSecondRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().firstFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 25),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 1, roomNumber: 1),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .firstFloorFirstRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom().firstFloorFirstRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .firstFloorFirstRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().firstFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF0172B2),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '1',
                                style: TextStyle(
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 2, roomNumber: 2),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .secondFloorSecondRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom().secondFloorSecondRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .secondFloorSecondRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().secondFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 25),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 2, roomNumber: 1),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .secondFloorFirstRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom().secondFloorFirstRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .secondFloorFirstRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().secondFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF0172B2),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '2',
                                style: TextStyle(
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 3, roomNumber: 2),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .thirdFloorSecondRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom().thirdFloorSecondRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .thirdFloorSecondRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 2",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().thirdFloorSecondRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 25),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  userClickedOnRoom(
                                      Room(floorNumber: 3, roomNumber: 1),
                                      height);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: (_currentReservation
                                              .assignedRooms
                                              .thirdFloorFirstRoom)
                                          ? 8.5
                                          : 10),
                                  decoration: (alreadyOccupiedRoom().thirdFloorFirstRoom)
                                      ? alreadyOccupiedRoomBoxDecoration
                                      : (_currentReservation.assignedRooms
                                              .thirdFloorFirstRoom)
                                          ? selectedRoomBoxDecoration
                                          : unselectedRoomBoxDecoration,
                                  child: Text(
                                    "الغرفة 1",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: (alreadyOccupiedRoom().thirdFloorFirstRoom)
                                          ? Colors.white
                                          : Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF0172B2),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),

                  /*
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 35),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 20),
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 1.5,
                            offset: const Offset(0.25, 0.5),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 2, floorNumber: 1),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 1),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[1]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 1, floorNumber: 1),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 1),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[1]![1],
                            ),
                            const SizedBox(width: 15),
                            GestureDetector(
                              onTap: () {
                                print(
                                    "room 1 1 is null : ${roomReservationsMap[8] == null}");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color(0xFF001645),
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Text(
                                  '1',
                                  style: TextStyle(
                                    color: Color(0xFF001645),
                                    fontFamily: "Amiri",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 2, floorNumber: 2),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 2),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[2]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 1, floorNumber: 2),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 2),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[2]![1],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF0172B2),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '2',
                                style: TextStyle(
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 2, floorNumber: 3),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 3),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[3]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForManagementScreen(
                              room: Room(roomNumber: 1, floorNumber: 3),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 3),
                                    height,
                                    false);
                              },
                              ongoingReservation: widget.currentReservation,
                              previousReservationOfTheSameRoom:
                              roomReservationsMap[3]![1],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF0172B2),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  */

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "تعليق صاحب(ة) الطلب",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            fontSize: 22),
                      ),
                      SizedBox(width: 25)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        (_currentReservation.userComment == '')
                            ? 'لم يترك صاحب(ة) الطلب أي تعليق'
                            : _currentReservation.userComment,
                        textAlign: TextAlign.right,
                        style:
                            const TextStyle(fontFamily: "Amiri", fontSize: 18),
                      ),
                      const SizedBox(width: 25)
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
                      minLines: 4,
                      maxLines: 4,
                      textDirection: (textFieldIsArabic(adminComment)
                          ? TextDirection.rtl
                          : TextDirection.ltr),
                      textAlign: (textFieldIsArabic(adminComment))
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: (_currentReservation.adminComment == '')? "...معلومات إضافية حول الموعد" : _currentReservation.adminComment,
                        hintStyle: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.w100),
                      ),
                      onChanged: (String value) {
                        setState(() {
                          adminComment = value;
                          _currentReservation.adminComment = value;
                        });
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Text(
                        _inputWarningMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.red,
                          fontFamily: "Amiri",
                          fontSize: 15
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            userClickedOnNext(context, height, width, false);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            width: width * 0.4,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFFB20101)),
                            child: const Text(
                              'رفض',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            userClickedOnNext(context, height, width, true);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            width: width * 0.4,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: const Color(0xFF01B233)),
                            child: const Text(
                              'تأكيد',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Amiri",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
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
                    "تفاصيل الموعد",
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
