import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/reservation.dart';

class ReservationCreation {
  static Future<Map<String, dynamic>> userWithEmailExists(String email) async {
    try {
      CollectionReference users =
          FirebaseFirestore.instance.collection('users');
      QuerySnapshot documents =
          await users.where('email', isEqualTo: email).get();
      if (documents.docs.isEmpty) {
        return {
          'userExists' : false,
          'name' : '',
          'docID' : ''
        };
      } else {
        final userData = documents.docs.first.data() as Map<String, dynamic>;

        return {
          'userExists' : true,
          'name' : userData['full-name'] as String,
          'docID' : documents.docs.first.id
        };
      }
    } catch (e) {
      print('caught this error : $e');
      return {
        'userExists' : false,
        'name' : '',
        'docID' : ''
      };
    }
  }

  static int getIntegerFromGuests(Guests guests) {
    if (guests == Guests.Men) {
      return 0;
    } else if (guests == Guests.Women) {
      return 1;
    } else {
      return 2;
    }
  }

  static int getIntegerFromTimeSelected(TimeSelected timeSelected) {
    if (timeSelected == TimeSelected.Morning) {
      return 0;
    } else if (timeSelected == TimeSelected.Afternoon) {
      return 1;
    } else if (timeSelected == TimeSelected.Evening) {
      return 2;
    } else {
      return 3;
    }
  }

  static Future createUtilityReservation(
    final String userDocID,
    final String title,
    final DateTime startDate,
    final DateTime finishDate,
    final String description,
    final String userName,
      final bool isAccepted,
      final String email,
  ) async {
    try {
      await FirebaseFirestore.instance.collection('utilities').add({
        'userDocID': userDocID,
        'title': title,
        'startDate': Timestamp.fromDate(startDate),
        'finishDate': Timestamp.fromDate(finishDate),
        'description': description,
        'status': (isAccepted)? 1 : 2, // 0 for rejected, 1 for accepted, 2 for pending
        'lastUpdated': Timestamp.now(),
        'userName': userName,
        'adminComment' : '',
        'email' : email
      });
    } catch (e) {
      rethrow;
    }
  }

  static Future createReservation(
    final String userDocID,
    final DateTime startDateTime,
    final DateTime finishDateTime,
    final int startTimeOfDay,
    final int finishTimeOfDay,
    final bool needKitchen,
    final bool needProjectorScreen,
    final int guestNature, // 0 for men 1 for women 2 for children
    final int numberOfGuests,
    final String title,
    final String comment,
    final String userName,
    final String companionDocID,
    final String companionName,
  ) async {
    try {
      await FirebaseFirestore.instance.collection('reservations').add({
        'userDocID': userDocID,
        'startTimestamp': Timestamp.fromDate(startDateTime),
        'finishTimestamp': Timestamp.fromDate(finishDateTime),
        'startTimeOfDay': startTimeOfDay,
        'finishTimeOfDay': finishTimeOfDay,
        'needKitchen': needKitchen,
        'needProjectorScreen': needProjectorScreen,
        'guestNature': guestNature,
        'numberOfGuests': numberOfGuests,
        'title': title,
        'comment': comment,
        'status': 2, // 0 for rejected, 1 for accepted, 2 for pending
        'assignedRooms': [false, false, false, false, false, false],
        'lastUpdated': Timestamp.now(),
        'userName': userName,
        'companionDocID': companionDocID,
        'companionName': companionName,
        'adminComment' : '',
      });
    } catch (e) {
      rethrow;
    }
  }


  static Future createReservationForAdmin(Reservation reservation) async{

    int getIntegerFromGuests(Guests guests) {
      if (guests == Guests.Men) {
        return 0;
      } else if (guests == Guests.Women) {
        return 1;
      } else {
        return 2;
      }
    }

    int getIntegerFromTimeSelected(TimeSelected timeSelected) {
      if (timeSelected == TimeSelected.Morning) {
        return 0;
      } else if (timeSelected == TimeSelected.Afternoon) {
        return 1;
      } else if (timeSelected == TimeSelected.Evening) {
        return 2;
      } else {
        return 3;
      }
    }

    try {
      await FirebaseFirestore.instance.collection('reservations').add({
        'userDocID': reservation.userDocID,
        'startTimestamp': Timestamp.fromDate(reservation.dateOfReservation),
        'finishTimestamp': Timestamp.fromDate(reservation.finishDate),
        'startTimeOfDay': getIntegerFromTimeSelected(reservation.startTimeOfDay),
        'finishTimeOfDay': getIntegerFromTimeSelected(reservation.finishTimeOfDay),
        'needKitchen': reservation.needKitchen,
        'needProjectorScreen': reservation.needProjectorScreen,
        'guestNature': getIntegerFromGuests(reservation.guests),
        'numberOfGuests': reservation.number0fAttendees,
        'title': reservation.title,
        'comment': '',
        'status': 1, // 0 for rejected, 1 for accepted, 2 for pending
        'assignedRooms': reservation.assignedRooms.getAsList(),
        'lastUpdated': Timestamp.now(),
        'userName': reservation.userName,
        'companionDocID': reservation.companionDocID,
        'companionName': reservation.companionName,
        'adminComment' : reservation.adminComment,
      });
    } catch (e){
      rethrow;
    }
  }


}
