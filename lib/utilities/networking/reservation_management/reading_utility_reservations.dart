import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/utility_reservation.dart';

class ReadingUtilityReservations {
  static UtilityReservation getUtilityReservationFromData(Map<String, dynamic> data) {
    ReservationState getReservationStateFromInteger(int number){
      if (number == 0){
        return ReservationState.Rejected;
      } else if (number == 1){
        return ReservationState.Accepted;
      } else {
        return ReservationState.Processing;
      }
    }
    return UtilityReservation(
        dateOfReservation: data['startDate'].toDate(),
        dateOfEndOfReservation: data['finishDate'].toDate(),
        reservationState: getReservationStateFromInteger(data['status'] as int),
    title: data['title'] as String,
    userComment: data['description'],
    userName: data['userName'],
      adminComment: data['adminComment'],
      email: data['email'],
    );
  }
}
