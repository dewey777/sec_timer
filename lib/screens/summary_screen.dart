import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/salary_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SalaryProvider>();
    final settings = provider.settings;
    final currencyFormat = NumberFormat('#,###', 'ko_KR');

    return Scaffold(
      appBar: AppBar(
        title: const Text('수입 요약'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // 시급 카드
          _buildSummaryCard(
            context,
            title: '시급',
            amount: settings.hourlyRate,
            icon: Icons.access_time,
            color: Colors.orange,
            currencyFormat: currencyFormat,
          ),
          const SizedBox(height: 16),

          // 일급 카드
          _buildSummaryCard(
            context,
            title: '오늘 (${settings.dailyHours.toInt()}시간)',
            amount: settings.dailyRate,
            icon: Icons.today,
            color: Colors.green,
            currencyFormat: currencyFormat,
          ),
          const SizedBox(height: 16),

          // 주급 카드
          _buildSummaryCard(
            context,
            title: '이번 주 (${settings.weeklyHours.toInt()}시간)',
            amount: settings.weeklyRate,
            icon: Icons.date_range,
            color: Colors.blue,
            currencyFormat: currencyFormat,
          ),
          const SizedBox(height: 16),

          // 월급 카드
          _buildSummaryCard(
            context,
            title: '이번 달',
            amount: settings.monthlyRate,
            icon: Icons.calendar_month,
            color: Colors.purple,
            currencyFormat: currencyFormat,
          ),
          const SizedBox(height: 16),

          // 연봉 카드
          _buildSummaryCard(
            context,
            title: '연봉',
            amount: settings.annualSalary,
            icon: Icons.savings,
            color: Colors.amber,
            currencyFormat: currencyFormat,
          ),
          const SizedBox(height: 32),

          // 재미 통계
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '재미있는 통계',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFunStat(
                    '1분에',
                    '₩${currencyFormat.format(settings.perMinute.toInt())}',
                  ),
                  _buildFunStat(
                    '1초에',
                    '₩${settings.perSecond.toStringAsFixed(2)}',
                  ),
                  _buildFunStat(
                    '화장실 5분',
                    '₩${currencyFormat.format((settings.perMinute * 5).toInt())}',
                  ),
                  _buildFunStat(
                    '점심시간 1시간',
                    '₩${currencyFormat.format(settings.hourlyRate.toInt())}',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context, {
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
    required NumberFormat currencyFormat,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₩${currencyFormat.format(amount.toInt())}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFunStat(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 15)),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
