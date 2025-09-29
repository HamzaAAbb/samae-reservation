import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_creations/loading_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';


class ChoosingRoomLongReservation extends StatefulWidget {
  const ChoosingRoomLongReservation({super.key,
  required this.userDocID,
    required this.startDateTime,
    required this.finishDateTime,
    required this.startTimeOfDay,
    required this.finishTimeOfDay,
    required this.needKitchen,
    required this.needProjectorScreen,
    required this.guestNature,
    required this.numberOfGuests,
    required this.title,
    required this.comment,
    required this.userName,
    required this.companionDocID,
    required this.companionName,
    required this.listOfReservationInformation,
    required this.companionEmail,
    required this.userEmail,
  });

  final String userDocID;
  final DateTime startDateTime;
  final DateTime finishDateTime;
  final int startTimeOfDay;
  final int finishTimeOfDay;
  final bool needKitchen;
  final bool needProjectorScreen;
  final int guestNature; // men or women or children
  final int numberOfGuests;
  final String title;
  final String comment;
  final String userName;
  final String companionDocID;
  final String companionName;
  final List<ReservationInformation> listOfReservationInformation;
  final String userEmail;
  final String companionEmail;

  @override
  State<ChoosingRoomLongReservation> createState() => _ChoosingRoomLongReservationState();
}

class _ChoosingRoomLongReservationState extends State<ChoosingRoomLongReservation> {



  late Reservation _currentReservation;

  TimeSelected _getTimeSelectedFromInteger(int number) {
    if (number == 0){
      return TimeSelected.Morning;
    } else if (number == 1){
      return TimeSelected.Afternoon;
    } else if (number == 2){
      return TimeSelected.Evening;
    } else {
      return TimeSelected.Night;
    }
  }

  Guests _getGuestsFromInteger(int number){
    if (number == 0){
      return Guests.Men;
    } else if (number == 1) {
      return Guests.Women;
    } else {
      return Guests.Children;
    }
  }

  @override
  void initState() {
    super.initState();
    _currentReservation = Reservation(
      dateOfReservation: widget.startDateTime,
      reservationState: ReservationState.Processing,
      needKitchen: widget.needKitchen,
      needProjectorScreen: widget.needProjectorScreen,
      assignedRooms: AssignedRooms(),
      finishTimeOfDay: _getTimeSelectedFromInteger(widget.finishTimeOfDay),
      startTimeOfDay: _getTimeSelectedFromInteger(widget.startTimeOfDay),
      finishDate: widget.finishDateTime,
      title: widget.title,
      number0fAttendees: widget.numberOfGuests,
      userComment: '',
      guests: _getGuestsFromInteger(widget.guestNature),
      userName: widget.userName,
      companionName: widget.companionName,
      companionDocID: widget.companionDocID,
      userDocID: widget.userDocID,
      adminComment: widget.comment,
    );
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

  void _userClickedOnConfirm(BuildContext context, double width, double height) {
    Navigator.pop(context);
    _showFailingPopupMessage(context, height, width);
    Navigator.push(context, MaterialPageRoute(builder: (context) => LoadingScreen(reservation: _currentReservation, companionEmail: widget.companionEmail, userEmail: widget.userEmail,)));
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
                              width: width * 0.15,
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
                              width: width * 0.15,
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

  void _showFailingPopupMessage(BuildContext context, double height, double width) {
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
                            width: width * 0.3,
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

  void userClickedOnRoom(Room selectedRoom, double height) {
    bool roomIsAlreadyOccupied = alreadyOccupiedRoom().roomIsOccupied(selectedRoom);
    if (!roomIsAlreadyOccupied) {
      setState(() {
        _currentReservation.assignedRooms.changeStateOfRoom(selectedRoom);
      });
    }
  }


  AssignedRooms alreadyOccupiedRoom(){
    AssignedRooms result = AssignedRooms();

    for (ReservationInformation reservationInformation in widget.listOfReservationInformation){
      if (reservationInformation.reservation.reservationState == ReservationState.Accepted && areReservationsOverlapping(_currentReservation, reservationInformation.reservation)){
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


  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.height;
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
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
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Expanded(
                          child: Text(
                            _inputWarningMessage,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Colors.red,
                                fontFamily: "Amiri",
                                fontSize: 15
                            ),
                          ),
                        )
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        _userClickedOnNext(context, height, width);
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
              ],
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
