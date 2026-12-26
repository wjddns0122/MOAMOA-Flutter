import 'package:flutter/material.dart';
import 'package:moamoa/core/theme/moa_theme.dart';

/// 관리자가 고를 수 있는 출석 상태입니다. (API 6-1 의 PRESENT · LATE · ABSENT)
///
/// 아직 체크하지 않은 미체크(UNCHECKED)는 고를 수 없어 넣지 않고, 상태가 없음(null)으로 나타냅니다.
enum AttendanceStatusOption { present, late, absent }

/// 칩·인원 칸에 보여줄 문구와 색입니다.
extension AttendanceStatusOptionX on AttendanceStatusOption {
  String get label => switch (this) {
    AttendanceStatusOption.present => '출석',
    AttendanceStatusOption.late => '지각',
    AttendanceStatusOption.absent => '결석',
  };

  /// 골랐을 때 칩 바탕색. 결석만 빨간색입니다.
  Color get pickedColor => switch (this) {
    AttendanceStatusOption.present ||
    AttendanceStatusOption.late => MoaColors.accent,
    AttendanceStatusOption.absent => MoaColors.danger,
  };

  /// 인원 칸의 숫자 색입니다.
  Color get countColor => switch (this) {
    AttendanceStatusOption.present => MoaColors.accentText,
    AttendanceStatusOption.late => MoaColors.textPrimary,
    AttendanceStatusOption.absent => MoaColors.danger,
  };
}
