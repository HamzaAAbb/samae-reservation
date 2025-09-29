import 'dart:ui';

Map<int, String> arabicDayIfTheWeek = {
  1: "الإثنين",
  2: "الثلاثاء",
  3: "الأربعاء",
  4: "الخميس",
  5: "الجمعة",
  6: "السبت",
  7: "الأحَد",
};

enum TimeSelected { Morning, Afternoon, Evening, Night, NotSelected }

enum Guests { Men, Women, Children, NotSelectedYet }

enum ReservationState { Accepted, Rejected, Processing }

Map<TimeSelected, String> timeSelectedToString = {
  TimeSelected.Morning: 'morning',
  TimeSelected.Evening: 'evening',
  TimeSelected.Afternoon: 'afternoon',
  TimeSelected.Night: 'night',
};

Map<TimeSelected, String> timeSelectedToArabicString = {
  TimeSelected.Morning: 'الصباح',
  TimeSelected.Evening: 'العصر',
  TimeSelected.Afternoon: 'الظهر',
  TimeSelected.Night: 'الليل',
};

Map<String, TimeSelected> stringToTimeSelected = {
  'morning': TimeSelected.Morning,
  'evening': TimeSelected.Evening,
  'night': TimeSelected.Night,
  'afternoon': TimeSelected.Afternoon
};

const Color checkBoxColor = Color(0xFF001645);
