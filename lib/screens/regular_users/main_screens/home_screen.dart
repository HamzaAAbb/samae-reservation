import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled/screens/profile_screen.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/initial_reservation_screen.dart';
import 'package:untitled/screens/regular_users/creating_reservation_screens/utility_reservation_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reservation_information.dart';
import 'package:untitled/utilities/networking/reservation_management/reading_reservations.dart';
import 'package:untitled/utilities/networking/reservation_management/reading_utility_reservations.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_reusable_container.dart';
import 'package:untitled/utilities/utilities_reusable_container.dart';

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

enum SelectedOption { Home, Message, Notification }

class _HomeScreenState extends State<HomeScreen> {
  bool optionsAreSelected = false;

  List<Widget> _listOfReservationWidgets = [];

  List<Widget> _getListOfReservationWidgets(List<ReservationInformation> list, double width, double height){
    List<Widget> result = [];

    for (ReservationInformation reservationInformation in list){
      result.add(
      ReservationReusableContainer(
      reservation: reservationInformation.reservation,
      width: width,
      height: height,
      docId: reservationInformation.docID,
      )
      );
    }


    return result;
  }

  List<Widget> _getListOfUtilityWidgets(List<UtilityReservationInformation> list, double width, double height){
    List<Widget> result = [];

    for (UtilityReservationInformation utilityReservationInformation in list){
      result.add(
          Column(
            mainAxisAlignment:
            MainAxisAlignment.start,
            children: [
              UtilitiesReusableContainer(
                utilityReservation: utilityReservationInformation.utilityReservation,
                height: height,
                width: width,
              ),
              const SizedBox(height: 70)
            ],
          )
      );
    }

    return result;
  }

/*
  List<Reservation> listOfUpcomingReservations = [
    Reservation(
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
    ),
    Reservation(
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
    ),
    Reservation(
      dateOfReservation: DateTime(2024, 6, 5),
      needKitchen: true,
      needProjectorScreen: false,
      reservationState: ReservationState.Accepted,
      assignedRooms: AssignedRooms(
          secondFloorFirstRoom: true,
          secondFloorSecondRoom: true,
          thirdFloorSecondRoom: true,
          thirdFloorFirstRoom: true),
      startTimeOfDay: TimeSelected.Afternoon,
      finishTimeOfDay: TimeSelected.Morning,
      number0fAttendees: 17,
      finishDate: DateTime.now().add(const Duration(days: 14)),
      title: '',
      userComment: '',
    ),
    Reservation(
      dateOfReservation: DateTime(2024, 6, 5),
      needKitchen: false,
      needProjectorScreen: true,
      reservationState: ReservationState.Accepted,
      assignedRooms: AssignedRooms(thirdFloorSecondRoom: true),
      startTimeOfDay: TimeSelected.Afternoon,
      finishTimeOfDay: TimeSelected.Morning,
      number0fAttendees: 17,
      finishDate: DateTime.now().add(const Duration(days: 14)),
      title: '',
      userComment: '',
    ),
    Reservation(
      dateOfReservation: DateTime(2024, 6, 5),
      needKitchen: true,
      needProjectorScreen: false,
      reservationState: ReservationState.Rejected,
      assignedRooms: AssignedRooms(),
      startTimeOfDay: TimeSelected.Afternoon,
      finishTimeOfDay: TimeSelected.Morning,
      number0fAttendees: 17,
      finishDate: DateTime.now().add(const Duration(days: 14)),
      title: '',
      userComment: '',
    ),
    Reservation(
      dateOfReservation: DateTime(2024, 6, 5),
      needKitchen: true,
      needProjectorScreen: false,
      reservationState: ReservationState.Rejected,
      assignedRooms: AssignedRooms(),
      startTimeOfDay: TimeSelected.Afternoon,
      finishTimeOfDay: TimeSelected.Morning,
      number0fAttendees: 17,
      finishDate: DateTime.now().add(const Duration(days: 14)),
      title: '',
      userComment: '',
    ),
    Reservation(
      dateOfReservation: DateTime(2024, 6, 5),
      needKitchen: true,
      needProjectorScreen: false,
      reservationState: ReservationState.Accepted,
      assignedRooms: AssignedRooms.firstFloor(),
      startTimeOfDay: TimeSelected.Afternoon,
      finishTimeOfDay: TimeSelected.Morning,
      number0fAttendees: 17,
      finishDate: DateTime.now().add(const Duration(days: 14)),
      title: '',
      userComment: '',
    ),
  ];

  List<UtilityReservation> listOfUpcomingUtilityReservation = [
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Accepted,
    ),
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Processing,
    ),
    UtilityReservation(
      dateOfReservation: DateTime.now(),
      dateOfEndOfReservation: DateTime.now().add(const Duration(days: 5)),
      reservationState: ReservationState.Rejected,
    ),
  ];
*/

  bool isMorning(){
    int hour = DateTime.now().hour;
    return (hour >= 6 && hour < 18);
  }



  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 2,
                      color: const Color(0xFF001645),
                    ),
                  ),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(userInfo: widget.userInfo)));
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                      child: Image.asset(
                          'assets/images/${(widget.userInfo['userData']['gender'] ? '27' : '26')}.png'), // Replace with your own image path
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
            Expanded(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 15),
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
                        const SizedBox(height: 30),
                        Column(
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'المواعيد القادمة',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                SizedBox(width: 10),
                              ],
                            ),
                            const SizedBox(height: 12.5),

                            if (widget.listOfReservations.isNotEmpty) carousel_slider.CarouselSlider(
                                items: _getListOfReservationWidgets(widget.listOfReservations, width, height),
                                options: carousel_slider.CarouselOptions(
                                    initialPage: 0,
                                    height: 0.25 * height,
                                    enableInfiniteScroll: false,
                                    autoPlay: false,
                                    reverse: true,
                                    viewportFraction: 0.5))
                            else Row(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/11.png",
                                  height: 0.25 * height,
                                )
                              ],
                            ),
                            /*
                            StreamBuilder<QuerySnapshot>(
                              stream: _streamOfReservations,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const SpinKitFadingCircle(
                                    color: Color(0xFF699BF7),
                                    size: 60,
                                  );
                                }
                                if (snapshot.hasData) {
                                  if (snapshot.data!.docs.isNotEmpty) {
                                    _listOfReservationWidgets = [];
                                    for (DocumentSnapshot document
                                        in snapshot.data!.docs) {
                                      Map<String, dynamic> data = document
                                          .data() as Map<String, dynamic>;
                                      if (data['userDocID'] ==
                                              widget.userInfo['docID'] ||
                                          data['companionEmail'] ==
                                              widget.userInfo['email']) {
                                        _listOfReservationWidgets.add(
                                            ReservationReusableContainer(
                                                reservation: ReadingReservations
                                                    .getReservationObjectFromData(
                                                        data),
                                                width: width,
                                                height: height));
                                      }
                                    }
                                    if (_listOfReservationWidgets.isNotEmpty) {
                                      return CarouselSlider(
                                          items: _listOfReservationWidgets,
                                          options: CarouselOptions(
                                              initialPage: 0,
                                              height: 0.25 * height,
                                              enableInfiniteScroll: false,
                                              autoPlay: false,
                                              reverse: true,
                                              viewportFraction: 0.5));
                                    } else {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/11.png",
                                            height: 0.25 * height,
                                          )
                                        ],
                                      );
                                    }
                                  } else {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/11.png",
                                          height: 0.25 * height,
                                        )
                                      ],
                                    );
                                  }
                                }

                                return const SpinKitFadingCircle(
                                  color: Color(0xFF699BF7),
                                  size: 60,
                                );
                              },
                            ),
                          */

                          ],
                        ),
                        const SizedBox(height: 40),
                        Column(
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  'طلبات جاهزة للتسليم',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: "Amiri",
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                SizedBox(width: 10),
                              ],
                            ),
                            const SizedBox(height: 12.5),

                            if (widget.listOfUtilityReservations.isNotEmpty) carousel_slider.CarouselSlider(
                                items: _getListOfUtilityWidgets(widget.listOfUtilityReservations, width, height),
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
                            )

                            //stream 1 not the one
                            /*
                            StreamBuilder<QuerySnapshot>(
                              stream: _streamOfUtilities,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.done) {
                                  if (snapshot.hasData) {
                                    print('snapshot has data');
                                    if (snapshot.data!.docs.isEmpty) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/10.png",
                                            height: 0.13 * height + 70,
                                          )
                                        ],
                                      );
                                    } else {
                                      print('docs is not empty');
                                      _listOfUtilityWidgets = [];
                                      for (DocumentSnapshot document
                                          in snapshot.data!.docs) {
                                        Map<String, dynamic> data = document
                                            .data() as Map<String, dynamic>;
                                        _listOfUtilityWidgets.add(Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            UtilitiesReusableContainer(
                                              utilityReservation:
                                                  ReadingUtilityReservations
                                                      .getUtilityReservationFromData(
                                                          data),
                                              height: height,
                                              width: width,
                                            ),
                                            const SizedBox(height: 70)
                                          ],
                                        ));
                                      }
                                      if (_listOfUtilityWidgets.isNotEmpty) {
                                        print(_listOfUtilityWidgets.length);
                                        return CarouselSlider(
                                            items: _listOfUtilityWidgets,
                                            options: CarouselOptions(
                                                height: 0.13 * height + 70,
                                                enableInfiniteScroll: false,
                                                autoPlay: false,
                                                reverse: true,
                                                viewportFraction: 0.92));
                                      } else {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/10.png",
                                              height: 0.13 * height + 70,
                                            )
                                          ],
                                        );
                                      }
                                    }
                                  } else {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/10.png",
                                          height: 0.13 * height + 70,
                                        )
                                      ],
                                    );
                                  }
                                } else {
                                  return const SpinKitFadingCircle(
                                    color: Color(0xFF699BF7),
                                    size: 60,
                                  );
                                }
                              },
                            ),*/


                    /*
                            StreamBuilder(
                              stream: _streamOfUtilities,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const SpinKitFadingCircle(
                                    color: Color(0xFF699BF7),
                                    size: 60,
                                  );
                                }
                                if (snapshot.hasData) {
                                  if (snapshot.data!.docs.isNotEmpty) {
                                    _listOfUtilityWidgets = [];
                                    for (DocumentSnapshot document
                                        in snapshot.data!.docs) {
                                      Map<String, dynamic> data = document
                                          .data() as Map<String, dynamic>;
                                      _listOfUtilityWidgets.add(
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            UtilitiesReusableContainer(
                                              utilityReservation:
                                                  ReadingUtilityReservations
                                                      .getUtilityReservationFromData(
                                                          data),
                                              height: height,
                                              width: width,
                                            ),
                                            const SizedBox(height: 70)
                                          ],
                                        ),
                                      );
                                    }
                                    if (_listOfUtilityWidgets.isEmpty) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/10.png",
                                            height: 0.13 * height + 70,
                                          )
                                        ],
                                      );
                                    } else {
                                      return CarouselSlider(
                                          items: _listOfUtilityWidgets,
                                          options: CarouselOptions(
                                              height: 0.13 * height + 70,
                                              enableInfiniteScroll: false,
                                              autoPlay: false,
                                              reverse: true,
                                              viewportFraction: 0.92));
                                    }
                                  } else {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/10.png",
                                          height: 0.13 * height + 70,
                                        )
                                      ],
                                    );
                                  }
                                } else {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/10.png",
                                        height: 0.13 * height + 70,
                                      )
                                    ],
                                  );
                                }
                              },
                            ),
                            */
                          ],
                        ),
                        //SizedBox(height: 30,)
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
                                setState(() {
                                  optionsAreSelected = false;
                                });
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            UtilityReservationScreen(
                                              userID: widget.userInfo['docID'],
                                              userName: widget.userInfo['userName'],
                                              email: widget.userInfo['email'],
                                            )));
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
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            InitialReservationScreen(
                                              userDocID: widget.userInfo['docID'],
                                              userName: widget.userInfo['userName'],
                                              userEmail: widget.userInfo['email'],
                                            )));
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
          ],
        ),
      ),
    );
  }
}
