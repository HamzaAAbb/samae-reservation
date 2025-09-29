class Room {
  late int floorNumber;
  late int roomNumber;

  Room({
    required this.floorNumber,
    required this.roomNumber,
  });
}

class AssignedRooms {
  late bool firstFloorFirstRoom;
  late bool firstFloorSecondRoom;
  late bool secondFloorFirstRoom;
  late bool secondFloorSecondRoom;
  late bool thirdFloorFirstRoom;
  late bool thirdFloorSecondRoom;

  AssignedRooms({
    this.firstFloorFirstRoom = false,
    this.firstFloorSecondRoom = false,
    this.secondFloorFirstRoom = false,
    this.secondFloorSecondRoom = false,
    this.thirdFloorFirstRoom = false,
    this.thirdFloorSecondRoom = false,
  });

  AssignedRooms.firstFloor({
    this.firstFloorFirstRoom = true,
    this.firstFloorSecondRoom = true,
    this.secondFloorFirstRoom = false,
    this.secondFloorSecondRoom = false,
    this.thirdFloorFirstRoom = false,
    this.thirdFloorSecondRoom = false,
  });

  AssignedRooms.secondFloor({
    this.firstFloorFirstRoom = false,
    this.firstFloorSecondRoom = false,
    this.secondFloorFirstRoom = true,
    this.secondFloorSecondRoom = true,
    this.thirdFloorFirstRoom = false,
    this.thirdFloorSecondRoom = false,
  });

  AssignedRooms.thirdFloor({
    this.firstFloorFirstRoom = false,
    this.firstFloorSecondRoom = false,
    this.secondFloorFirstRoom = false,
    this.secondFloorSecondRoom = false,
    this.thirdFloorFirstRoom = true,
    this.thirdFloorSecondRoom = true,
  });

  List<int> occupiedFloors() {
    List<int> result = [];
    if (firstFloorFirstRoom && firstFloorSecondRoom) {
      result.add(1);
    }
    if (secondFloorFirstRoom && secondFloorSecondRoom) {
      result.add(2);
    }
    if (thirdFloorFirstRoom && thirdFloorSecondRoom) {
      result.add(3);
    }
    return result;
  }


  bool roomIsOccupied(Room room){
    int floorNumber = room.floorNumber;
    int roomNumber = room.roomNumber;
    if (floorNumber == 1){
      if (roomNumber == 1 && firstFloorFirstRoom){
        return true;
      }
      if (roomNumber == 2 && firstFloorSecondRoom){
        return true;
      }
    }
    if (floorNumber == 2){
      if (roomNumber == 1 && secondFloorFirstRoom){
        return true;
      }
      if (roomNumber == 2 && secondFloorSecondRoom){
        return true;
      }
    }
    if (floorNumber == 3){
      if (roomNumber == 1 && thirdFloorFirstRoom){
        return true;
      }
      if (roomNumber == 2 && thirdFloorSecondRoom){
        return true;
      }
    }
    return false;
  }

  bool allRoomsUnoccupied(){
    return !firstFloorFirstRoom && !firstFloorSecondRoom && !secondFloorFirstRoom && !secondFloorSecondRoom && !thirdFloorFirstRoom && !thirdFloorSecondRoom;
  }


  List<Room> occupiedRooms() {
    List<Room> result = [];
    if (firstFloorFirstRoom) {
      result.add(Room(floorNumber: 1, roomNumber: 1));
    }
    if (firstFloorSecondRoom) {
      result.add(Room(floorNumber: 1, roomNumber: 2));
    }
    if (secondFloorFirstRoom) {
      result.add(Room(floorNumber: 2, roomNumber: 1));
    }
    if (secondFloorSecondRoom) {
      result.add(Room(floorNumber: 2, roomNumber: 2));
    }
    if (thirdFloorFirstRoom) {
      result.add(Room(floorNumber: 3, roomNumber: 1));
    }
    if (thirdFloorSecondRoom) {
      result.add(Room(floorNumber: 3, roomNumber: 2));
    }
    return result;
  }

  void changeStateOfRoom(Room room) {
    if (room.floorNumber == 1) {
      if (room.roomNumber == 1) {
        firstFloorFirstRoom = !firstFloorFirstRoom;
      } else {
        firstFloorSecondRoom = !firstFloorSecondRoom;
      }
    } else if (room.floorNumber == 2) {
      if (room.roomNumber == 1) {
        secondFloorFirstRoom = !secondFloorFirstRoom;
      } else {
        secondFloorSecondRoom = !secondFloorSecondRoom;
      }
    } else {
      if (room.roomNumber == 1) {
        thirdFloorFirstRoom = !thirdFloorFirstRoom;
      } else {
        thirdFloorSecondRoom = !thirdFloorSecondRoom;
      }
    }
  }


  List<bool> getAsList() => [
    firstFloorFirstRoom,
    firstFloorSecondRoom,
    secondFloorFirstRoom,
    secondFloorSecondRoom,
    thirdFloorFirstRoom,
    thirdFloorSecondRoom
  ];
}
