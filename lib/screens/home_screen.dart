import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/salary_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalaryProvider>(
      builder: (context, provider, _) {
        // 설정 안 됐으면 설정 화면으로 유도
        if (!provider.isConfigured) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.monetization_on_outlined,
                      size: 80,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      '급여 카운터',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '연봉과 근무시간을 설정하면\n실시간으로 돈이 올라가는 걸 볼 수 있어요',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 32),
                    FilledButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/settings'),
                      icon: const Icon(Icons.settings),
                      label: const Text('설정하기'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // 설정 완료 시 메인 화면
        return Scaffold(
          appBar: AppBar(
            title: const Text('급여 카운터'),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => Navigator.pushNamed(context, '/settings'),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 실시간 카운터 카드
                _buildMenuCard(
                  context,
                  icon: Icons.play_circle_filled,
                  title: '실시간 카운터',
                  subtitle: '출근하면 돈이 올라가는 걸 봐요',
                  color: Colors.green,
                  onTap: () => Navigator.pushNamed(context, '/counter'),
                ),
                const SizedBox(height: 16),
                // 수입 요약 카드
                _buildMenuCard(
                  context,
                  icon: Icons.bar_chart,
                  title: '수입 요약',
                  subtitle: '오늘/이번 주/이번 달 예상 수입',
                  color: Colors.blue,
                  onTap: () => Navigator.pushNamed(context, '/summary'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
