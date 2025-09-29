import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/long_reservation_management_screen.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/short_reservation_management_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/managing_rooms.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reusable_cobntainer_for_admin.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key,
    required this.listOfReservations,
    required this.listOfUtilityReservations});
  final List<ReservationInformation> listOfReservations;
  final List<UtilityReservationInformation> listOfUtilityReservations;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  final TextStyle regularTS = const TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );





  final TextStyle selectedTS = const TextStyle(
      color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16);

  TimeSelected timeSelected = TimeSelected.Afternoon;
/*
  Map<int, Map<int, Reservation?>> roomReservationsMap = {
    1: {
      1: Reservation(
        dateOfReservation: DateTime.now().add(const Duration(days: 3)),
        needKitchen: true,
        needProjectorScreen: false,
        reservationState: ReservationState.Processing,
        assignedRooms: AssignedRooms(),
        startTimeOfDay: TimeSelected.Afternoon,
        finishTimeOfDay: TimeSelected.Morning,
        number0fAttendees: 17,
        finishDate: DateTime.now().add(const Duration(days: 14)),
        title: '',
        userComment: '',
        guests: Guests.Men,
          companionDocID: '',
          companionName: '',
          userName: '',
          userDocID: ''
      ),
    },
    2: {
      2: Reservation(
        dateOfReservation: DateTime.now().add(const Duration(days: 3)),
        needKitchen: true,
        needProjectorScreen: false,
        reservationState: ReservationState.Processing,
        assignedRooms: AssignedRooms(),
        startTimeOfDay: TimeSelected.Afternoon,
        finishTimeOfDay: TimeSelected.Morning,
        number0fAttendees: 17,
        finishDate: DateTime.now().add(const Duration(days: 14)),
        title: '',
        userComment: '',
        guests: Guests.Women,
          companionDocID: '',
          companionName: '',
          userName: '',
          userDocID: ''
      ),
    },
    3: {
      1: Reservation(
        dateOfReservation: DateTime.now().add(const Duration(days: 3)),
        needKitchen: true,
        needProjectorScreen: false,
        reservationState: ReservationState.Processing,
        assignedRooms: AssignedRooms(),
        startTimeOfDay: TimeSelected.Afternoon,
        finishTimeOfDay: TimeSelected.Morning,
        number0fAttendees: 17,
        finishDate: DateTime.now().add(const Duration(days: 14)),
        title: '',
        userComment: '',
        guests: Guests.Children,
          companionDocID: '',
          companionName: '',
          userName: '',
          userDocID: ''
      )
    },
  };
*/
  Map<int, Map<int, ReservationInformation?>> getRoomReservationMap(DateTime selectedDate, TimeSelected timeSelected){
    Map<int, Map<int, ReservationInformation?>> result = {
      1 :{
        1 : null,
        2 : null,
      },
      2 :{
        1 : null,
        2 : null,
      },
      3 :{
        1 : null,
        2 : null,
      },
    };
    for (ReservationInformation reservationInformation in widget.listOfReservations){
      if  (reservationInformation.reservation.reservationState == ReservationState.Accepted && reservationInformation.reservation.timingIsIncluded(selectedDate, timeSelected)){
        if (reservationInformation.reservation.assignedRooms.firstFloorFirstRoom){
          result[1]![1] = reservationInformation;
        }
        if (reservationInformation.reservation.assignedRooms.firstFloorSecondRoom){
          result[1]![2] = reservationInformation;
        }
        if (reservationInformation.reservation.assignedRooms.secondFloorFirstRoom){
          result[2]![1] = reservationInformation;
        }
        if (reservationInformation.reservation.assignedRooms.secondFloorSecondRoom){
          result[2]![2] = reservationInformation;
        }
        if (reservationInformation.reservation.assignedRooms.thirdFloorFirstRoom){
          result[3]![1] = reservationInformation;
        }
        if (reservationInformation.reservation.assignedRooms.thirdFloorSecondRoom){
          result[3]![2] = reservationInformation;
        }
      }
    }
    return result;
  }

/*
  List<UtilityReservation> listOfUpcomingUtilityReservation = [
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Accepted,
      userName: 'zfzef',
    ),
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Processing,
      userName: 'zfzef',
    ),
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Rejected,
      userName: 'zfzef',
    ),
  ];
*/


  List<Widget> listOfUpcomingUtilitiesReservationsWidgets(double width, double height, double bottomMargin) {
    List<Widget> result = [];

    for (UtilityReservationInformation utilityReservationInformation in widget.listOfUtilityReservations){
      result.add(
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UtilitiesReusableContainerForAdmin(
              utilityReservation: utilityReservationInformation.utilityReservation,
              height: height,
              width: width,
              utilityDocID: utilityReservationInformation.docID,
            ),
            SizedBox(height: bottomMargin)
          ],
        ),
      );
    }

    return result;
  }


  void userClickedOnRoom1(Room selectedRoom, double height, bool roomIsAlreadyOccupied) {
    ReservationInformation? reservationInformation = getRoomReservationMap(_selectedDay, timeSelected)[selectedRoom.floorNumber]![selectedRoom.roomNumber];
    if (reservationInformation != null) {
      bool reservationIsLong = reservationInformation.reservation.isALongReservation();
      if (reservationIsLong) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => LongReservationManagementScreenForProcessingOrders(
          currentReservation: reservationInformation.reservation,
          reservationDocID: reservationInformation.docID,
          listOfReservationInformation: widget.listOfReservations,
        )));
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ShortReservationManagementScreenForProcessingOrders(
          currentReservation: reservationInformation.reservation,
          reservationDocID: reservationInformation.docID,
          listOfReservationInformation: widget.listOfReservations,
        )));
      }
    }
  }







  @override
  Widget build(BuildContext context) {
    BoxDecoration selectedBoxDecoration = BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF6596FF), width: 3));

    BoxDecoration unselectedBoxDecoration = BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF01456C), width: 1.5));

    EdgeInsets unselectedPadding = const EdgeInsets.symmetric(vertical: 5.5);
    EdgeInsets selectedPadding = const EdgeInsets.symmetric(vertical: 4);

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
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'المواعيد المبرمجة',
                        style: TextStyle(
                            fontFamily: "Amiri",
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Night;
                            });
                          },
                          child: Container(
                            decoration: (timeSelected == TimeSelected.Night)
                                ? selectedBoxDecoration
                                : unselectedBoxDecoration,
                            padding: (timeSelected == TimeSelected.Night)
                                ? selectedPadding
                                : unselectedPadding,
                            width: width * 0.19,
                            child: Image.asset(
                              "assets/images/18.png",
                              height: 35,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Evening;
                            });
                          },
                          child: Container(
                            decoration: (timeSelected == TimeSelected.Evening)
                                ? selectedBoxDecoration
                                : unselectedBoxDecoration,
                            padding: (timeSelected == TimeSelected.Evening)
                                ? selectedPadding
                                : unselectedPadding,
                            width: width * 0.19,
                            child: Image.asset(
                              "assets/images/19.png",
                              height: 35,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Afternoon;
                            });
                          },
                          child: Container(
                            decoration: (timeSelected == TimeSelected.Afternoon)
                                ? selectedBoxDecoration
                                : unselectedBoxDecoration,
                            padding: (timeSelected == TimeSelected.Afternoon)
                                ? selectedPadding
                                : unselectedPadding,
                            width: width * 0.19,
                            child: Image.asset(
                              "assets/images/16.png",
                              height: 35,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              timeSelected = TimeSelected.Morning;
                            });
                          },
                          child: Container(
                            decoration: (timeSelected == TimeSelected.Morning)
                                ? selectedBoxDecoration
                                : unselectedBoxDecoration,
                            padding: (timeSelected == TimeSelected.Morning)
                                ? selectedPadding
                                : unselectedPadding,
                            width: width * 0.19,
                            child: Image.asset(
                              "assets/images/17.png",
                              height: 35,
                            ),
                          ),
                        ),
                      ],
                    ),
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
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 2, floorNumber: 1),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 1),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[1]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 1, floorNumber: 1),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 1),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[1]![1],
                            ),
                            const SizedBox(width: 15),
                            Container(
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
                            )
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 2, floorNumber: 2),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 2),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[2]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 1, floorNumber: 2),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 2),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[2]![1],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF001645),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '2',
                                style: TextStyle(
                                  color: Color(0xFF001645),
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
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 2, floorNumber: 3),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 2, floorNumber: 3),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[3]![2],
                            ),
                            const SizedBox(width: 25),
                            RoomWidgetForHomeAndCalendarScreen(
                              room: Room(roomNumber: 1, floorNumber: 3),
                              onTap: () {
                                userClickedOnRoom1(
                                    Room(roomNumber: 1, floorNumber: 3),
                                    height,
                                    false);
                              },
                              previousReservationInformationOfTheSameRoom:
                              getRoomReservationMap(_selectedDay, timeSelected)[3]![1],
                            ),
                            const SizedBox(width: 15),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xFF001645),
                                      width: 1.5),
                                  borderRadius: BorderRadius.circular(5)),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  color: Color(0xFF001645),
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
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'الطلبيات المبرمجة',
                        style: TextStyle(
                            fontFamily: "Amiri",
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  const SizedBox(height: 15),
                  if (widget.listOfUtilityReservations.isNotEmpty) carousel_slider.CarouselSlider(
                      items: listOfUpcomingUtilitiesReservationsWidgets(
                          width, height, 70),
                      options: carousel_slider.CarouselOptions(
                          height: 0.13 * height + 70,
                          enableInfiniteScroll: false,
                          autoPlay: false,
                          reverse: true,
                          viewportFraction: 0.92))
                  else Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/10.png",
                        height: 0.13 * height + 70,
                      )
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
                    "المواعيد القادمة",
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
