import 'package:flutter/material.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/utility_reservation_information.dart';
import 'package:untitled/utilities/administration/reservation_administration/notification_widget.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen(
      {super.key,
      required this.listOfReservationInformation,
      required this.listOfUtilityReservationInformation});
  final List<ReservationInformation> listOfReservationInformation;
  final List<UtilityReservationInformation> listOfUtilityReservationInformation;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {


  List<Map<String, dynamic>> getMapFromBothLists() {
    List<Map<String, dynamic>> result = [];

    for (ReservationInformation reservationInformation
        in widget.listOfReservationInformation) {
      result.add({
        'time': reservationInformation.lastUpdated,
        'widget': NotificationWidgetReservation(
          reservation: reservationInformation.reservation,
          reservationDocID: reservationInformation.docID,
          listOfReservationInformation: widget.listOfReservationInformation,
        ),
      });
    }

    for (UtilityReservationInformation utilityReservationInformation
        in widget.listOfUtilityReservationInformation) {
      result.add({
        'time': utilityReservationInformation.lastUpdated,
        'widget': NotificationWidgetUtilityReservation(
          utilityDocID: utilityReservationInformation.docID,
          utilityReservation: utilityReservationInformation.utilityReservation,
          userName: utilityReservationInformation.userName,
        ),
      });
    }

    return result;
  }


  List<Widget> _getSortedWidgets(List<Map<String, dynamic>> timeAndWidgetList) {
    timeAndWidgetList.sort(
        (a, b) => (b['time'] as DateTime).compareTo(a['time'] as DateTime));
    List<Widget> sortedWidgets = timeAndWidgetList
        .map<Widget>((map) => map['widget'] as Widget)
        .toList();
    sortedWidgets.insert(0, const SizedBox(height: 80));
    return sortedWidgets;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: (widget.listOfReservationInformation.isEmpty &&
                      widget.listOfUtilityReservationInformation.isEmpty)
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 0.435 * height - 35,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/10.png",
                              height: 0.13 * height + 70,
                            )
                          ],
                        ),
                      ],
                    )
                  : Column(
                      children: _getSortedWidgets(getMapFromBothLists()),
                    ),

            ),
            Container(
              height: 65,
              color: const Color(0xFF001645),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "حالة الطلبات",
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
