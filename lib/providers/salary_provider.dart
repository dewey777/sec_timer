import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/salary_settings.dart';

class SalaryProvider extends ChangeNotifier {
  SalarySettings _settings = const SalarySettings();
  bool _isWorking = false;
  DateTime? _workStartTime;
  double _earnedAmount = 0;

  SalarySettings get settings => _settings;
  bool get isWorking => _isWorking;
  DateTime? get workStartTime => _workStartTime;
  double get earnedAmount => _earnedAmount;

  bool get isConfigured => _settings.annualSalary > 0;

  /// 저장된 설정 불러오기
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _settings = SalarySettings(
      annualSalary: prefs.getDouble('annualSalary') ?? 0,
      weeklyHours: prefs.getDouble('weeklyHours') ?? 40,
      dailyHours: prefs.getDouble('dailyHours') ?? 8,
    );
    notifyListeners();
  }

  /// 설정 저장
  Future<void> saveSettings(SalarySettings newSettings) async {
    _settings = newSettings;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('annualSalary', newSettings.annualSalary);
    await prefs.setDouble('weeklyHours', newSettings.weeklyHours);
    await prefs.setDouble('dailyHours', newSettings.dailyHours);
    notifyListeners();
  }

  /// 출근 (카운터 시작)
  void startWork() {
    _isWorking = true;
    _workStartTime = DateTime.now();
    _earnedAmount = 0;
    notifyListeners();
  }

  /// 퇴근 (카운터 정지)
  void stopWork() {
    _isWorking = false;
    notifyListeners();
  }

  /// 현재까지 번 금액 계산 (실시간 호출용)
  double calculateCurrentEarnings() {
    if (!_isWorking || _workStartTime == null) return _earnedAmount;
    final elapsed = DateTime.now().difference(_workStartTime!);
    _earnedAmount = elapsed.inMilliseconds / 1000.0 * _settings.perSecond;
    return _earnedAmount;
  }

  /// 카운터 리셋
  void resetCounter() {
    _earnedAmount = 0;
    _workStartTime = null;
    _isWorking = false;
    notifyListeners();
  }
}
