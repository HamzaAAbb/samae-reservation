import 'package:untitled/utilities/reservation_management/reservation.dart';

class ReservationInformation {
  late DateTime lastUpdated;
  late Reservation reservation;
  late String docID;

  ReservationInformation({
    required this.reservation,
    required this.lastUpdated,
    required this.docID,
});

}