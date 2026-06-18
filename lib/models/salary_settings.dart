class SalarySettings {
  final double annualSalary; // 연봉 (원)
  final double weeklyHours; // 주당 근무시간
  final double dailyHours; // 일일 근무시간

  const SalarySettings({
    this.annualSalary = 0,
    this.weeklyHours = 40,
    this.dailyHours = 8,
  });

  /// 시급 계산 (연봉 / 52주 / 주당 근무시간)
  double get hourlyRate {
    if (weeklyHours == 0) return 0;
    return annualSalary / 52 / weeklyHours;
  }

  /// 분당 급여
  double get perMinute => hourlyRate / 60;

  /// 초당 급여
  double get perSecond => hourlyRate / 3600;

  /// 일급
  double get dailyRate => hourlyRate * dailyHours;

  /// 주급
  double get weeklyRate => hourlyRate * weeklyHours;

  /// 월급 (연봉 / 12)
  double get monthlyRate => annualSalary / 12;

  SalarySettings copyWith({
    double? annualSalary,
    double? weeklyHours,
    double? dailyHours,
  }) {
    return SalarySettings(
      annualSalary: annualSalary ?? this.annualSalary,
      weeklyHours: weeklyHours ?? this.weeklyHours,
      dailyHours: dailyHours ?? this.dailyHours,
    );
  }
}
