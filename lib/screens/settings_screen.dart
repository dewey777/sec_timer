import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/salary_settings.dart';
import '../providers/salary_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _salaryController;
  late TextEditingController _weeklyHoursController;
  late TextEditingController _dailyHoursController;

  @override
  void initState() {
    super.initState();
    final settings = context.read<SalaryProvider>().settings;
    _salaryController = TextEditingController(
      text: settings.annualSalary > 0
          ? settings.annualSalary.toInt().toString()
          : '',
    );
    _weeklyHoursController = TextEditingController(
      text: settings.weeklyHours.toString(),
    );
    _dailyHoursController = TextEditingController(
      text: settings.dailyHours.toString(),
    );
  }

  @override
  void dispose() {
    _salaryController.dispose();
    _weeklyHoursController.dispose();
    _dailyHoursController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final newSettings = SalarySettings(
      annualSalary: double.tryParse(_salaryController.text) ?? 0,
      weeklyHours: double.tryParse(_weeklyHoursController.text) ?? 40,
      dailyHours: double.tryParse(_dailyHoursController.text) ?? 8,
    );

    context.read<SalaryProvider>().saveSettings(newSettings);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('저장했어요!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('설정'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              '연봉 정보',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _salaryController,
              decoration: const InputDecoration(
                labelText: '연봉 (원)',
                hintText: '예: 50000000',
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '연봉을 입력해주세요';
                }
                final salary = double.tryParse(value);
                if (salary == null || salary <= 0) {
                  return '올바른 금액을 입력해주세요';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            const Text(
              '근무 시간',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _weeklyHoursController,
              decoration: const InputDecoration(
                labelText: '주당 근무시간',
                hintText: '예: 40',
                prefixIcon: Icon(Icons.schedule),
                border: OutlineInputBorder(),
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '주당 근무시간을 입력해주세요';
                }
                final hours = double.tryParse(value);
                if (hours == null || hours <= 0 || hours > 168) {
                  return '1~168 사이로 입력해주세요';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _dailyHoursController,
              decoration: const InputDecoration(
                labelText: '일일 근무시간',
                hintText: '예: 8',
                prefixIcon: Icon(Icons.today),
                border: OutlineInputBorder(),
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '일일 근무시간을 입력해주세요';
                }
                final hours = double.tryParse(value);
                if (hours == null || hours <= 0 || hours > 24) {
                  return '1~24 사이로 입력해주세요';
                }
                return null;
              },
            ),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: _save,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                '저장',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
