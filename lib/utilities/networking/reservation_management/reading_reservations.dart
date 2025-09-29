import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';

class ReadingReservations {
  static Reservation getReservationObjectFromData(Map<String, dynamic> data) {

    AssignedRooms getAssignedRoomsFromListOfBooleans(List list) {
      return AssignedRooms(
        firstFloorFirstRoom: list[0],
        firstFloorSecondRoom: list[1],
        secondFloorFirstRoom: list[2],
        secondFloorSecondRoom: list[3],
        thirdFloorFirstRoom: list[4],
        thirdFloorSecondRoom: list[5],
      );
    }


    ReservationState getReservationStateFromInteger(int number){
      if (number == 0){
        return ReservationState.Rejected;
      } else if (number == 1){
        return ReservationState.Accepted;
      } else {
        return ReservationState.Processing;
      }
    }



    TimeSelected getTimeSelectedFromInteger(int number) {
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

    Guests getGuestsFromInteger(int number){
      if (number == 0){
        return Guests.Men;
      } else if (number == 1) {
        return Guests.Women;
    } else {
        return Guests.Children;
      }
    }

    Timestamp startTimestamp = data['startTimestamp'] as Timestamp;
    Timestamp finishTimestamp = data['finishTimestamp'] as Timestamp;

    return Reservation(
        dateOfReservation: startTimestamp.toDate(),
        reservationState: getReservationStateFromInteger(data['status'] as int),
        needKitchen: data['needKitchen'] as bool,
        needProjectorScreen: data['needProjectorScreen'] as bool,
        assignedRooms: getAssignedRoomsFromListOfBooleans(data['assignedRooms'] as List),
        finishTimeOfDay: getTimeSelectedFromInteger(data['finishTimeOfDay'] as int),
        startTimeOfDay: getTimeSelectedFromInteger(data['startTimeOfDay'] as int),
        finishDate: finishTimestamp.toDate(),
        title: data['title'] as String,
        number0fAttendees: data['numberOfGuests'] as int,
        userComment: data['comment'] as String,
        userName: data['userName'] as String,
        companionName: data['companionName'] as String,
      companionDocID: data['companionDocID'] as String,
      userDocID: data['userDocID'] as String,
      adminComment: data['adminComment'] as String,
      guests: getGuestsFromInteger(data['guestNature'] as int),

      );
  }


}
