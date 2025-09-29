import 'package:flutter/material.dart';
import 'package:untitled/screens/regular_users/monitoring_reservation/reservation_detailed_screen.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';

class ReservationReusableContainer extends StatefulWidget {
  const ReservationReusableContainer({
    super.key,
    required this.reservation,
    required this.width,
    required this.height,
    required this.docId,
  });

  final Reservation reservation;
  final double height;
  final double width;
  final String docId;

  @override
  State<ReservationReusableContainer> createState() =>
      _ReservationReusableContainerState();
}

class _ReservationReusableContainerState
    extends State<ReservationReusableContainer> {
  String getDateDescriptionString(DateTime date) =>
      "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')} : ${arabicDayIfTheWeek[date.weekday]}";

  Widget getBottomWidget(List<int> listOfOccupiedFloors,
      List<Room> listOfOccupiedRooms, ReservationState reservationState) {
    if (reservationState == ReservationState.Accepted) {
      if (listOfOccupiedRooms.isNotEmpty) {
        if (listOfOccupiedFloors.isNotEmpty) {
          String text = '';
          if (listOfOccupiedFloors.length == 1) {
            text = 'الطابق: ';
            text = '$text${listOfOccupiedFloors[0]}';
          } else {
            listOfOccupiedFloors.sort();
            text = 'الطابق';
            text = '${listOfOccupiedFloors[0]} :$text';
            for (int i = 1; i < listOfOccupiedFloors.length; i++) {
              text = '${listOfOccupiedFloors[i]} ,$text';
            }
          }
          return Expanded(
              flex: 9,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(7.5),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0172B2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontFamily: "Amiri",
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ));
        } else {
          return Expanded(
              flex: 9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF01B233),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      "الغرفة: " + '${listOfOccupiedRooms[0].roomNumber}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontFamily: "Amiri",
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0172B2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      "الطابق: " + '${listOfOccupiedRooms[0].floorNumber}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontFamily: "Amiri",
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                  ),
                ],
              ));
        }
      }
    }

    if (reservationState == ReservationState.Processing) {
      return Expanded(
          flex: 9,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(7.5),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB2AB01),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Text(
                    "قيد المعالجة",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Amiri",
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
              ),
            ],
          ));
    }

    return Expanded(
        flex: 9,
        child: Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(7.5),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFB20101),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "مرفوض",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Amiri",
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
              ),
            ),
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ReservationDetailedScreen(
              reservation: widget.reservation,
              docId: widget.docId,
            ),
          ),
        );
      },
      child: Container(
        height: 0.25 * widget.height,
        width: 0.4 * widget.width,
        decoration: BoxDecoration(
            border: Border.all(width: 4, color: const Color(0xFF0172B2)),
            borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          if (widget.reservation.dateOfReservation.day ==
                  widget.reservation.finishDate.day &&
              widget.reservation.dateOfReservation.month ==
                  widget.reservation.finishDate.month &&
              widget.reservation.dateOfReservation.year ==
                  widget.reservation.finishDate.year)
            Expanded(
              flex: 9,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(7.5, 12.5, 0, 0),
                        child: Text(
                          getDateDescriptionString(
                              widget.reservation.dateOfReservation),
                          style: const TextStyle(
                              color: Colors.black,
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                          margin: const EdgeInsets.fromLTRB(0, 12.5, 7.5, 0),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7.5, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB24B01),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Icon(
                            Icons.calendar_month,
                            color: Colors.white,
                            size: 17,
                          )),
                    ],
                  ),
                ],
              ),
            )
          else
            Expanded(
              flex: 9,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(7.5, 12.5, 0, 0),
                        child: Text(
                          getDateDescriptionString(
                              widget.reservation.dateOfReservation),
                          style: const TextStyle(
                              color: Colors.black,
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 12.5, 7.5, 0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB24B01),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          "من",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(7.5, 7.5, 0, 0),
                        child: Text(
                          getDateDescriptionString(
                              widget.reservation.finishDate),
                          style: const TextStyle(
                              color: Colors.black,
                              fontFamily: "Amiri",
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 7.5, 7.5, 0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFB24B01),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          "إلى",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: "Amiri",
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          Expanded(
              flex: 5,
              child: Text(
                widget.reservation.title,
                style: const TextStyle(
                    color: Colors.black,
                    fontFamily: "Amiri",
                    fontWeight: FontWeight.bold,
                    fontSize: 21),
              )),
          getBottomWidget(
              widget.reservation.assignedRooms.occupiedFloors(),
              widget.reservation.assignedRooms.occupiedRooms(),
              widget.reservation.reservationState),
        ]),
      ),
    );
  }
}
