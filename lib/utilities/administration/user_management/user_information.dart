class UserInformation {
  late String fullName;
  late bool isAdmin;
  late bool accountActivated;
  late String phoneNumber;
  late String email;
  late bool gender; // 0 for men and 1 for women
  late bool needToChangePassword;

  UserInformation({
    required this.email,
    required this.fullName,
    required this.isAdmin,
    required this.phoneNumber,
    required this.gender,
    required this.accountActivated,
    required this.needToChangePassword,
  });
}
