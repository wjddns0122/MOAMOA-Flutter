/// 참석 응답 시트에서 고를 수 있는 답입니다. (API 2-6 의 ATTENDING · UNDECIDED · NOT_ATTENDING)
enum ScheduleResponseOption { attending, undecided, notAttending }

/// 시트에 보여줄 문구입니다.
extension ScheduleResponseOptionLabelX on ScheduleResponseOption {
  String get label => switch (this) {
    ScheduleResponseOption.attending => '참석할게요',
    ScheduleResponseOption.undecided => '아직 모르겠어요',
    ScheduleResponseOption.notAttending => '이번엔 불참할게요',
  };
}
