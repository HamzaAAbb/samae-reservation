import 'package:untitled/utilities/reservation_management/utility_reservation.dart';

class UtilityReservationInformation {
  late DateTime lastUpdated;
  late UtilityReservation utilityReservation;
  late String docID;
  late String userName;

  UtilityReservationInformation({
    required this.utilityReservation,
    required this.lastUpdated,
    required this.docID,
    required this.userName,
  });
}