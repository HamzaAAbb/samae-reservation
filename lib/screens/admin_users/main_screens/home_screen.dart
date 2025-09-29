import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_creations/initial_reservation_creation_screen.dart';
import 'package:untitled/screens/admin_users/reservation_creations/utility_creation_screen.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/long_reservation_management_screen.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/short_reservation_management_screen.dart';
import 'package:untitled/screens/profile_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/managing_rooms.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reusable_cobntainer_for_admin.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.userInfo,
  required this.listOfReservations,
  required this.listOfUtilityReservations});
  final Map<String, dynamic> userInfo;
  final List<ReservationInformation> listOfReservations;
  final List<UtilityReservationInformation> listOfUtilityReservations;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  TimeSelected timeSelected = TimeSelected.Afternoon;
  bool optionsAreSelected = false;

  void userClickedOnRoom1(Room selectedRoom, double height, bool roomIsAlreadyOccupied) {
    ReservationInformation? reservationInformation = getRoomReservationMap(timeSelected)[selectedRoom.floorNumber]![selectedRoom.roomNumber];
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

  Map<int, Map<int, ReservationInformation?>> getRoomReservationMap(TimeSelected timeSelected){
    DateTime selectedDate = DateTime.now();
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


  List<Widget> _listOfUpcomingUtilitiesReservationsWidgets(double width, double height, double bottomMargin) {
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


  bool isMorning(){
    int hour = DateTime.now().hour;
    return (hour >= 6 && hour < 18);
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(userInfo: widget.userInfo)));
                        },
                        child: Container(
                          margin: const EdgeInsets.all(10),
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 2,
                              color: const Color(0xFF001645),
                            ),
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 20,
                            child: Image.asset(
                                'assets/images/${(widget.userInfo['userData']['gender']? '27' : '26')}.png'), // Replace with your own image path
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: RichText(
                          textAlign: TextAlign.end,
                          text: TextSpan(children: [
                            const TextSpan(
                              text: '!مرحبا بك',
                              style: TextStyle(
                                  fontFamily: 'Amiri',
                                  color: Colors.black,
                                  fontSize: 16),
                            ),
                            TextSpan(
                              text: '\n${widget.userInfo['userData']['full-name']}',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Amiri',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                  height: 0.7),
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin:
                            const EdgeInsets.symmetric(horizontal: 15),
                            padding: const EdgeInsets.symmetric(
                                vertical: 15, horizontal: 25),
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage("assets/images/7.png"),
                                  fit: BoxFit.fill,
                                )),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/8.png",
                                      height: 25,
                                    ),
                                    Text(
                                      (isMorning())? "أذكار الصباح" : "أذكار المساء",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: "Amiri",
                                          fontSize: 16),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "\"" +
                                      "قال تعالى: \"فَاذْكُرُونِي أَذْكُرْكُمْ وَاشْكُرُوا لِي وَلَا تَكْفُرُونِ",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Amiri",
                                      fontSize: 16),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'مواعيد اليوم',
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
                              getRoomReservationMap(timeSelected)[1]![2],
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
                              getRoomReservationMap(timeSelected)[1]![1],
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
                              getRoomReservationMap(timeSelected)[2]![2],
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
                              getRoomReservationMap(timeSelected)[2]![1],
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
                              getRoomReservationMap(timeSelected)[3]![2],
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
                              getRoomReservationMap(timeSelected)[3]![1],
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
                      items: _listOfUpcomingUtilitiesReservationsWidgets(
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
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (optionsAreSelected)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const UtilityCreationScreen()));
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 5),
                          decoration: BoxDecoration(boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 0.25,
                              blurRadius: 2,
                              offset: const Offset(3, 4),
                            ),
                          ], shape: BoxShape.circle),
                          child: const CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.construction,
                              color: Color(0xFF699BF7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                if (optionsAreSelected)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            optionsAreSelected = false;
                          });
                          Navigator.push(context,
                          MaterialPageRoute(builder: (context) => InitialReservationCreationScreen(listOfReservationInformation: widget.listOfReservations,)));
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 5),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 0.25,
                                blurRadius: 2,
                                offset: const Offset(3, 4),
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.calendar_month,
                              color: Color(0xFF699BF7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      optionsAreSelected = !optionsAreSelected;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 5, 20, 15),
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            spreadRadius: 0.25,
                            blurRadius: 2,
                            offset: const Offset(3, 4),
                          ),
                        ], shape: BoxShape.circle),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.add_task,
                            color: (optionsAreSelected)
                                ? const Color(0xFF0172B2)
                                : Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
