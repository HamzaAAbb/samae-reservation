import 'package:flutter/material.dart';
import 'package:untitled/utilities/administration/reservation_administration/reservation_information.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';

enum RoomState { AlreadyReserved, Selected, Unselected }

class RoomWidgetForManagementScreen extends StatefulWidget {
  const RoomWidgetForManagementScreen({
    super.key,
    required this.room,
    this.previousReservationInformationOfTheSameRoom,
    required this.onTap,
    required this.ongoingReservation,
  });
  final Room room;
  final ReservationInformation? previousReservationInformationOfTheSameRoom;
  final Function() onTap;
  final Reservation ongoingReservation;

  @override
  State<RoomWidgetForManagementScreen> createState() => _RoomWidgetForManagementScreenState();
}

class _RoomWidgetForManagementScreenState extends State<RoomWidgetForManagementScreen> {
  RoomState getRoomState() {
    if (widget.previousReservationInformationOfTheSameRoom != null) {
      return RoomState.AlreadyReserved;
    } else if (widget.ongoingReservation.assignedRooms
        .roomIsOccupied(widget.room)) {
      return RoomState.Selected;
    } else {
      return RoomState.Unselected;
    }
  }

  BoxDecoration getBoxDecoration() {
    if (getRoomState() == RoomState.AlreadyReserved) {
      if (widget.previousReservationInformationOfTheSameRoom!.reservation.guests == Guests.Men) {
        // define the boxdecoration for an already reserved room by men
        return BoxDecoration(
          color: getColorFromGuest(Guests.Men),
          border: Border.all(color: getColorFromGuest(Guests.Men), width: 1.5),
        );
      } else if (widget.previousReservationInformationOfTheSameRoom!.reservation.guests ==
          Guests.Women) {
        //boxdecoration for women
        return BoxDecoration(
          color: getColorFromGuest(Guests.Women),
          border:
              Border.all(color: getColorFromGuest(Guests.Women), width: 1.5),
        );
      } else {
        return BoxDecoration(
          color: getColorFromGuest(Guests.Children),
          border:
              Border.all(color: getColorFromGuest(Guests.Children), width: 1.5),
        );
      }
    } else if (getRoomState() == RoomState.Selected) {
      return BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFB24B01), width: 3),
      );
    } else {
      return BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF001645), width: 1.5),
      );
    }
  }

  Color getColorFromGuest(Guests guest) {
    if (guest == Guests.Men) {
      return const Color(0xFF0172B2);
    } else if (guest == Guests.Women) {
      return const Color(0xFFB201AB);
    } else {
      return const Color(0xFF01B233);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          widget.onTap();
        },
        child: Container(
          padding: EdgeInsets.symmetric(
              vertical: (getRoomState() == RoomState.Selected)
                  ? 8.5
                  : (getRoomState() == RoomState.Unselected)
                      ? 10
                      : 12),
          decoration: getBoxDecoration(),
          child: (getRoomState() == RoomState.AlreadyReserved)
              ? Icon(Icons.lock_outline,
                  color: Colors.white,
                  size: 22)
              : Text(
                  (widget.room.roomNumber == 1) ? "الغرفة 1" : "الغرفة 2",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: const Color(0xFF001645),
                    fontFamily: "Amiri",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
        ),
      ),
    );
  }
}




class RoomWidgetForHomeAndCalendarScreen extends StatefulWidget {
  const RoomWidgetForHomeAndCalendarScreen({
    super.key,
    required this.room,
    this.previousReservationInformationOfTheSameRoom,
    required this.onTap,
  });
  final Room room;
  final ReservationInformation? previousReservationInformationOfTheSameRoom;
  final Function() onTap;

  @override
  State<RoomWidgetForHomeAndCalendarScreen> createState() => _RoomWidgetForHomeAndCalendarScreenState();
}

class _RoomWidgetForHomeAndCalendarScreenState extends State<RoomWidgetForHomeAndCalendarScreen> {
  RoomState getRoomState() {
    if (widget.previousReservationInformationOfTheSameRoom != null) {
      return RoomState.AlreadyReserved;
    } else {
      return RoomState.Unselected;
    }
  }

  BoxDecoration getBoxDecoration() {
    if (getRoomState() == RoomState.AlreadyReserved) {
      if (widget.previousReservationInformationOfTheSameRoom!.reservation.guests == Guests.Men) {
        // define the boxdecoration for an already reserved room by men
        return BoxDecoration(
          color: Colors.white,
          border: Border.all(color: getColorFromGuest(Guests.Men), width: 3),
        );
      } else if (widget.previousReservationInformationOfTheSameRoom!.reservation.guests ==
          Guests.Women) {
        //boxdecoration for women
        return BoxDecoration(
          color: Colors.white,
          border:
          Border.all(color: getColorFromGuest(Guests.Women), width: 3),
        );
      } else {
        return BoxDecoration(
          color: Colors.white,
          border:
          Border.all(color: getColorFromGuest(Guests.Children), width: 3),
        );
      }
    } else if (getRoomState() == RoomState.Selected) {
      return BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFB24B01), width: 3),
      );
    } else {
      return BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF001645), width: 1.5),
      );
    }
  }

  Color getColorFromGuest(Guests guest) {
    if (guest == Guests.Men) {
      return const Color(0xFF0172B2);
    } else if (guest == Guests.Women) {
      return const Color(0xFFB201AB);
    } else {
      return const Color(0xFF01B233);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          widget.onTap();
        },
        child: Container(
          padding: EdgeInsets.symmetric(
              vertical: (getRoomState() == RoomState.AlreadyReserved)
                  ? 8.5
                  : 10),
          decoration: getBoxDecoration(),
          child: Text(
            (widget.room.roomNumber == 1) ? "الغرفة 1" : "الغرفة 2",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: (getRoomState() == RoomState.AlreadyReserved)? getColorFromGuest(widget.previousReservationInformationOfTheSameRoom!.reservation.guests) : const Color(0xFF001645),
              fontFamily: "Amiri",
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
