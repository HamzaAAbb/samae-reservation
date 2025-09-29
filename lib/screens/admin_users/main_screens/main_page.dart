import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:rxdart/rxdart.dart';
import 'package:untitled/messages/messages_screen.dart';
import 'package:untitled/screens/admin_users/main_screens/calendar_screen.dart';
import 'package:untitled/screens/admin_users/main_screens/home_screen.dart';
import 'package:untitled/screens/admin_users/main_screens/notifications_screen.dart';
import 'package:untitled/screens/admin_users/user_management/users_screen.dart';
import 'package:untitled/screens/login_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reservation_information.dart';
import 'package:untitled/utilities/networking/reservation_management/reading_reservations.dart';
import 'package:untitled/utilities/networking/reservation_management/reading_utility_reservations.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, this.initialPage = 2, required this.userInfo});
  final int initialPage;
  final Map<String, dynamic> userInfo;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late int _selectedPageIndex;

  List<ReservationInformation> _listOfReservationsInformation = [];
  List<UtilityReservationInformation> _listOfUtilityReservationInformation = [];

  late Stream<List<QuerySnapshot>> _globalStream;
  late Stream<QuerySnapshot> _streamOfReservations;
  late Stream<QuerySnapshot> _streamOfUtilities;

  @override
  void initState() {
    super.initState();

    _selectedPageIndex = widget.initialPage;
    _streamOfReservations =
        FirebaseFirestore.instance.collection('reservations').snapshots();
    _streamOfUtilities = FirebaseFirestore.instance
        .collection('utilities')
        .orderBy('startDate', descending: false)
        .snapshots();

    _globalStream = Rx.combineLatest2(
      _streamOfReservations,
      _streamOfUtilities,
      (QuerySnapshot snapshot1, QuerySnapshot snapshot2) {
        return [snapshot1, snapshot2];
      },
    );
  }

  @override
  void dispose() {
    _streamOfReservations.drain();
    _streamOfUtilities.drain();
    _globalStream.drain();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Theme(
        data: ThemeData(
          splashColor: Colors.transparent,

          /// remove to get rid of ink splash effect on icons
          //highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          enableFeedback: false,
          backgroundColor: Colors.white,
          items: [

            BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Icon(
                      Icons.message_outlined,
                      size: 25,
                      color: (_selectedPageIndex == 0)
                          ? const Color(0xFF0172B2)
                          : Colors.black,
                    ),
                    if (_selectedPageIndex == 0) const SizedBox(height: 1),
                    if (_selectedPageIndex == 0)
                      Container(
                        height: 1,
                        width: 25,
                        color: const Color(0xFF0172B2),
                      ),
                  ],
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Icon(
                      Icons.calendar_month_sharp,
                      size: 25,
                      color: (_selectedPageIndex == 1)
                          ? const Color(0xFF0172B2)
                          : Colors.black,
                    ),
                    if (_selectedPageIndex == 1) const SizedBox(height: 1),
                    if (_selectedPageIndex == 1)
                      Container(
                        height: 1,
                        width: 25,
                        color: const Color(0xFF0172B2),
                      ),
                  ],
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Icon(
                      Icons.home,
                      size: 25,
                      color: (_selectedPageIndex == 2)
                          ? const Color(0xFF0172B2)
                          : Colors.black,
                    ),
                    if (_selectedPageIndex == 2) const SizedBox(height: 1),
                    if (_selectedPageIndex == 2)
                      Container(
                        height: 1,
                        width: 25,
                        color: const Color(0xFF0172B2),
                      ),
                  ],
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 25,
                      color: (_selectedPageIndex == 3)
                          ? const Color(0xFF0172B2)
                          : Colors.black,
                    ),
                    if (_selectedPageIndex == 3) const SizedBox(height: 1),
                    if (_selectedPageIndex == 3)
                      Container(
                        height: 1,
                        width: 25,
                        color: const Color(0xFF0172B2),
                      ),
                  ],
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Icon(
                      Icons.people_outlined,
                      size: 25,
                      color: (_selectedPageIndex == 4)
                          ? const Color(0xFF0172B2)
                          : Colors.black,
                    ),
                    if (_selectedPageIndex == 4) const SizedBox(height: 1),
                    if (_selectedPageIndex == 4)
                      Container(
                        height: 1,
                        width: 25,
                        color: const Color(0xFF0172B2),
                      ),
                  ],
                ),
                label: ''),
          ],
          currentIndex: _selectedPageIndex,
          onTap: (int newIndex) {
            setState(() {
              _selectedPageIndex = newIndex;
            });
          },
        ),
      ),
      body: StreamBuilder(
        stream: _globalStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return IndexedStack(
              index: _selectedPageIndex,
              children: [

                MessagesScreen(userInfo: widget.userInfo),
                const LoadingPageForScreens(), // in place of the calendar screen
                const LoadingPageForScreens(), // in place of the home screen
                const LoadingPageForScreens(),
                const UsersScreen(),
              ],
            );
          }

          if (snapshot.hasData) {
            QuerySnapshot snapshot1 = snapshot.data![0];
            QuerySnapshot snapshot2 = snapshot.data![1];
            _listOfReservationsInformation = [];
            _listOfUtilityReservationInformation = [];

            if (snapshot1.docs.isNotEmpty) {
              for (DocumentSnapshot document in snapshot1.docs) {
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                Timestamp lastUpdatedTimestamp = data['lastUpdated'] as Timestamp;
                _listOfReservationsInformation.add(ReservationInformation(
                    reservation: ReadingReservations.getReservationObjectFromData(data),
                    lastUpdated: lastUpdatedTimestamp.toDate(),
                    docID: document.id));
              }
            }

            if (snapshot2.docs.isNotEmpty) {
              for (DocumentSnapshot document in snapshot2.docs) {
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                Timestamp lastUpdatedTimestamp = data['lastUpdated'] as Timestamp;
                _listOfUtilityReservationInformation.add(UtilityReservationInformation(
                    utilityReservation: ReadingUtilityReservations.getUtilityReservationFromData(data),
                    lastUpdated: lastUpdatedTimestamp.toDate(),
                    docID: document.id,
                    userName: data['userName']
                  ));
              }
            }

            return IndexedStack(
              index: _selectedPageIndex,
              children: [

                MessagesScreen(userInfo: widget.userInfo),
                CalendarScreen(
                  listOfReservations: _listOfReservationsInformation,
                  listOfUtilityReservations: _listOfUtilityReservationInformation,
                ),
                HomeScreen(
                  userInfo: widget.userInfo,
                  listOfReservations: _listOfReservationsInformation,
                  listOfUtilityReservations: _listOfUtilityReservationInformation,
                ),
                NotificationsScreen(listOfReservationInformation: _listOfReservationsInformation, listOfUtilityReservationInformation: _listOfUtilityReservationInformation,),
                const UsersScreen(),
              ],
            );
          }

          return IndexedStack(
            index: _selectedPageIndex,
            children: [

              MessagesScreen(userInfo: widget.userInfo),
              const CalendarScreen(
                listOfReservations: [],
                listOfUtilityReservations: [],
              ),
              HomeScreen(
                userInfo: widget.userInfo,
                listOfReservations: const [],
                listOfUtilityReservations: const [],
              ),
              const NotificationsScreen(listOfReservationInformation: [], listOfUtilityReservationInformation: [],),
              const UsersScreen(),
            ],
          );
        },
      ),
      /*
      IndexedStack(
        index: _selectedPageIndex,
        children: [
          HomeScreen(userInfo: widget.userInfo),
          TempWidget(),
          CalendarScreen(),
          NotificationsScreen(),
          UsersScreen(),
        ],
      ),
      */
    );
  }
}

class LoadingPageForScreens extends StatelessWidget {
  const LoadingPageForScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SpinKitFadingCircle(
          color: Color(0xFF699BF7),
          size: 60,
        ),
      ),
    );
  }
}
