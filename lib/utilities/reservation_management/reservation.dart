import 'package:untitled/utilities/constants.dart';
import 'package:untitled/utilities/reservation_management/room_management.dart';

class Reservation {
  late ReservationState reservationState;
  late bool needKitchen;
  late bool needProjectorScreen;
  late AssignedRooms assignedRooms;
  late TimeSelected startTimeOfDay;
  late TimeSelected finishTimeOfDay;
  late DateTime finishDate;
  late String title;
  late int number0fAttendees;
  late DateTime dateOfReservation;
  late String userComment;
  late Guests guests;
  late String userName;
  late String companionName;
  late String userDocID;
  late String companionDocID;
  late String adminComment;


  Reservation({
    required this.dateOfReservation,
    required this.reservationState,
    required this.needKitchen,
    required this.needProjectorScreen,
    required this.assignedRooms,
    required this.finishTimeOfDay,
    required this.startTimeOfDay,
    required this.finishDate,
    required this.title,
    required this.number0fAttendees,
    required this.userComment,
    required this.guests,
    required this.userName,
    required this.companionName,
    required this.companionDocID,
    required this.userDocID,
    required this.adminComment
  });


  bool isNotForTheSameDay() {
    if (dateOfReservation == finishDate) {
      return false;
    } else {
      return true;
    }
  }


  bool isALongReservation() {
    if (dateOfReservation.day ==
        finishDate.day &&
        dateOfReservation.month ==
            finishDate.month &&
        dateOfReservation.year ==
            finishDate.year && startTimeOfDay == finishTimeOfDay) {
      return false;
    } else {
      return true;
    }
  }

  bool timingIsIncluded(DateTime date, TimeSelected timeSelected) {
    bool isSameDay(DateTime date1, DateTime date2) {
      return date1.year == date2.year &&
          date1.month == date2.month &&
          date1.day == date2.day;
    }

    bool isBeforeOrSameDay(DateTime date1, DateTime date2) {
      return date1.year < date2.year ||
          (date1.year == date2.year && date1.month < date2.month) ||
          (date1.year == date2.year && date1.month == date2.month &&
              date1.day <= date2.day);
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


    bool isAfterTheStart() {
      if (isBeforeOrSameDay(dateOfReservation, date)) {
        if (isSameDay(date, dateOfReservation)) {
          // they are in the same day
          // we compare the TimeSelected objects
          if (getIntegerFromTimeSelected(timeSelected) -
              getIntegerFromTimeSelected(startTimeOfDay) >= 0) {
            return true;
          } else {
            return false;
          }
        } else {
          return true;
        }
      }


      return false;
    }

    bool isBeforeTheEnd() {
      if (isBeforeOrSameDay(date, finishDate)) {
        if (isSameDay(date, finishDate)) {
          // they are in the same day
          // we compare the TimeSelected objects
          if (getIntegerFromTimeSelected(finishTimeOfDay) -
              getIntegerFromTimeSelected(timeSelected) >= 0) {
            return true;
          } else {
            return false;
          }
        } else {
          return true;
        }
      }
      return false;
    }

    if (isBeforeTheEnd() && isAfterTheStart()) {
      return true;
    }

    return false;
  }

  bool timesAreOverlapping(Reservation otherReservation) {
    bool isSameDay(DateTime date1, DateTime date2) {
      return date1.year == date2.year &&
          date1.month == date2.month &&
          date1.day == date2.day;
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

    bool isBeforeOrSameDay(DateTime date1, DateTime date2) {
      return date1.year < date2.year ||
          (date1.year == date2.year && date1.month < date2.month) ||
          (date1.year == date2.year && date1.month == date2.month &&
              date1.day <= date2.day);
    }

    bool date2StartsBetween(DateTime startDate1, int startTime1,
        DateTime finishDate1, int finishTime1, DateTime startDate2,
        int startTime2) {
      bool date2startsAfterDate1 = false;
      if (isBeforeOrSameDay(startDate1, startDate2)) {
        if (isSameDay(startDate1, startDate2)) {
          date2startsAfterDate1 = (startTime2 - startTime1 >= 0);
        } else {
          date2startsAfterDate1 = true;
        }
      }


      bool date2finishesBeforeDate1starts = false;
      if (isBeforeOrSameDay(startDate2, finishDate1)) {
        if (isSameDay(finishDate1, startDate2)) {
          date2startsAfterDate1 = (finishTime1 - startTime2 >= 0);
        } else {
          date2startsAfterDate1 = true;
        }
      }


      return date2startsAfterDate1 && date2finishesBeforeDate1starts;
    }

    bool bool1 = date2StartsBetween(
        dateOfReservation, getIntegerFromTimeSelected(startTimeOfDay),
        finishDate, getIntegerFromTimeSelected(finishTimeOfDay),
        otherReservation.dateOfReservation,
        getIntegerFromTimeSelected(otherReservation.startTimeOfDay));

    bool bool2 = date2StartsBetween(otherReservation.dateOfReservation,
        getIntegerFromTimeSelected(otherReservation.startTimeOfDay),
        otherReservation.finishDate,
        getIntegerFromTimeSelected(otherReservation.finishTimeOfDay),
        dateOfReservation, getIntegerFromTimeSelected(startTimeOfDay));

/*
    if (isBeforeOrSameDay(otherReservation.finishDate, dateOfReservation)){
      if (isBeforeOrSameDay(otherReservation.finishDate, dateOfReservation)){
        if (getIntegerFromTimeSelected(otherReservation.finishTimeOfDay) - getIntegerFromTimeSelected(startTimeOfDay) < 0){
          return false;
        }
      } else {
        return false;
      }
    }

    if (isBeforeOrSameDay(finishDate, otherReservation.dateOfReservation)){
      print('was here');
      if (isBeforeOrSameDay(finishDate, otherReservation.dateOfReservation)){
        if (getIntegerFromTimeSelected(finishTimeOfDay) - getIntegerFromTimeSelected(otherReservation.startTimeOfDay) < 0){
          return false;
        }
      } else {
        return false;
      }
    }
*/
    //print('was here');

    return bool1 || bool2;
  }
}
