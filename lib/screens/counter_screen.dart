import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/salary_provider.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  Timer? _timer;
  double _currentEarnings = 0;
  final _currencyFormat = NumberFormat('#,###', 'ko_KR');

  @override
  void initState() {
    super.initState();
    final provider = context.read<SalaryProvider>();
    if (provider.isWorking) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      setState(() {
        _currentEarnings =
            context.read<SalaryProvider>().calculateCurrentEarnings();
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _toggleWork() {
    final provider = context.read<SalaryProvider>();
    if (provider.isWorking) {
      provider.stopWork();
      _stopTimer();
    } else {
      provider.startWork();
      _startTimer();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SalaryProvider>();
    final isWorking = provider.isWorking;

    return Scaffold(
      appBar: AppBar(
        title: const Text('실시간 카운터'),
        actions: [
          if (isWorking || _currentEarnings > 0)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                provider.resetCounter();
                _stopTimer();
                setState(() {
                  _currentEarnings = 0;
                });
              },
            ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 상태 표시
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isWorking
                      ? Colors.green.withValues(alpha: 0.2)
                      : Colors.grey.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isWorking ? '근무 중 💰' : '대기 중',
                  style: TextStyle(
                    fontSize: 16,
                    color: isWorking ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // 금액 표시 (메인)
              Text(
                '₩${_currencyFormat.format(_currentEarnings.toInt())}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 8),

              // 소수점 (원 단위 이하)
              Text(
                '.${(_currentEarnings % 1).toStringAsFixed(2).substring(2)}원',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 16),

              // 시급 정보
              Text(
                '시급 ₩${_currencyFormat.format(provider.settings.hourlyRate.toInt())}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 60),

              // 경과 시간
              if (provider.workStartTime != null) ...[
                _buildElapsedTime(provider.workStartTime!),
                const SizedBox(height: 40),
              ],

              // 출근/퇴근 버튼
              SizedBox(
                width: 200,
                height: 200,
                child: ElevatedButton(
                  onPressed: _toggleWork,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor:
                        isWorking ? Colors.red[700] : Colors.green[700],
                    foregroundColor: Colors.white,
                    elevation: 8,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isWorking ? Icons.stop : Icons.play_arrow,
                        size: 48,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isWorking ? '퇴근' : '출근',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildElapsedTime(DateTime startTime) {
    final elapsed = DateTime.now().difference(startTime);
    final hours = elapsed.inHours;
    final minutes = elapsed.inMinutes % 60;
    final seconds = elapsed.inSeconds % 60;

    return Text(
      '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
      style: TextStyle(
        fontSize: 18,
        color: Colors.grey[400],
        fontFamily: 'monospace',
      ),
    );
  }
}
