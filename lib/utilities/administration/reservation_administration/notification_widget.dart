import 'package:flutter/material.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/long_reservation_management_screen.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/short_reservation_management_screen.dart';
import 'package:untitled/screens/admin_users/reservation_management_screens/utility_reservation_management_screen.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';

class NotificationWidgetReservation extends StatefulWidget {
  const NotificationWidgetReservation({
    super.key,
    required this.reservation,
    required this.listOfReservationInformation,
    required this.reservationDocID,
  });

  final Reservation reservation;
  final List<ReservationInformation> listOfReservationInformation;
  final String reservationDocID;

  @override
  State<NotificationWidgetReservation> createState() =>
      _NotificationWidgetReservationState();
}

class _NotificationWidgetReservationState
    extends State<NotificationWidgetReservation> {
  String displayStringFromDateTime(DateTime date) =>
      '${date.year}-${date.month}-${date.day}';

  @override
  Widget build(BuildContext context) {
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => (widget.reservation
                              .isALongReservation())
                          ? LongReservationManagementScreenForProcessingOrders(
                              currentReservation: widget.reservation,
                              reservationDocID: widget.reservationDocID,
                              listOfReservationInformation: widget.listOfReservationInformation,
                            )
                          : ShortReservationManagementScreenForProcessingOrders(
                              currentReservation: widget.reservation,
                              reservationDocID: widget.reservationDocID,
                              listOfReservationInformation: widget.listOfReservationInformation,
                            )));
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  width: width * 0.25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: boxColor[widget.reservation.reservationState]),
                  child: Text(
                    textAlign: TextAlign.center,
                    reservationStateString[
                        widget.reservation.reservationState]!,
                    style: const TextStyle(
                        color: Colors.white, fontFamily: "Amiri", fontSize: 16),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          widget.reservation.title,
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
                              displayStringFromDateTime(
                                  widget.reservation.dateOfReservation),
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 15),
                    Container(
                      width: 65,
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
                        "assets/images/30.png",
                        width: 60,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            height: 1,
            color: const Color(0xFFD9D9D9),
          ),
        ],
      ),
    );
  }
}

class NotificationWidgetUtilityReservation extends StatefulWidget {
  const NotificationWidgetUtilityReservation({
    super.key,
    required this.utilityReservation,
    required this.userName,
    required this.utilityDocID,
  });

  final UtilityReservation utilityReservation;
  final String userName;
  final String utilityDocID;


  @override
  State<NotificationWidgetUtilityReservation> createState() =>
      _NotificationWidgetUtilityReservationState();
}

class _NotificationWidgetUtilityReservationState
    extends State<NotificationWidgetUtilityReservation> {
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

  String displayStringFromDateTime(DateTime date) =>
      '${date.year}-${date.month}-${date.day}';

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UtilityReservationManagementScreen(
                utilityReservation: widget.utilityReservation,
                utilityDocID: widget.utilityDocID,
              ),
            ));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  width: width * 0.25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:
                          boxColor[widget.utilityReservation.reservationState]),
                  child: Text(
                    textAlign: TextAlign.center,
                    reservationStateString[
                        widget.utilityReservation.reservationState]!,
                    style: const TextStyle(
                        color: Colors.white, fontFamily: "Amiri", fontSize: 16),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          widget.utilityReservation.title,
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
                              displayStringFromDateTime(
                                  widget.utilityReservation.dateOfReservation),
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 15),
                    Container(
                      width: 65,
                      padding: const EdgeInsets.all(7.55),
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
                        "assets/images/9.png",
                        width: 35,
                        height: 35,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              height: 1,
              color: const Color(0xFFD9D9D9),
            ),
          ],
        ),
      ),
    );
  }
}
