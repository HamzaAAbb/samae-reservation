import 'package:untitled/utilities/constants.dart';

class UtilityReservation {
  late DateTime dateOfReservation;
  late DateTime dateOfEndOfReservation;
  late ReservationState reservationState;
  late String title;
  late String userComment;
  late String userName;
  late String adminComment;
  late String email;

  UtilityReservation ({
    required this.dateOfReservation,
    required this.dateOfEndOfReservation,
    required this.reservationState,
    this.title = "طلبات جاهزة للتسليم",
    this.userComment = '',
    required this.userName,
    required this.adminComment,
    required this.email
});

}