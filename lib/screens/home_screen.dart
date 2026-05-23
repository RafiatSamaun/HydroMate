import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'log_water_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _currentIntake = 1250;
  final int _dailyGoal = 2000;

  double get _progress => (_currentIntake / _dailyGoal).clamp(0.0, 1.0);
  int get _percentDone => (_progress * 100).round();

  String get _motivationMessage {
    if (_percentDone >= 100) return 'Goal achieved! Great job today! 🎉';
    if (_percentDone >= 75) return 'Almost there, keep going! 💪';
    if (_percentDone >= 50) return 'Good progress, keep going! 💪';
    if (_percentDone >= 25) return 'Good start! Stay hydrated 💧';
    return 'Start hydrating! Your body needs water 💧';
  }

  void _addWater(int amount) {
    setState(() {
      _currentIntake = math.min(_currentIntake + amount, _dailyGoal + 500);
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('+$amount ml added!'),
      backgroundColor: const Color(0xFF00B4D8),
      duration: const Duration(seconds: 1),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _resetToday() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Today?'),
        content: const Text('This will clear all water intake for today.'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() => _currentIntake = 0);
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00B4D8)),
            child: const Text('Reset', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final dateStr =
        '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';

    return Scaffold(
      backgroundColor: const Color(0xFFF0FBFF),
      body: SafeArea(
        child: Column(children: [
          // HEADER
          Container(
            color: const Color(0xFFD0F1FA),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    const Text('💧', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 6),
                    const Text('HydroMate',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF003F5C))),
                  ]),
                  Row(children: [
                    Text(dateStr,
                        style:
                            TextStyle(fontSize: 10, color: Colors.grey[600])),
                    const SizedBox(width: 8),
                    const CircleAvatar(
                        radius: 14,
                        backgroundColor: Color(0xFF0077B6),
                        child: Text('SR',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold))),
                  ]),
                ]),
          ),

          Expanded(
              child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              // PROGRESS RING
              SizedBox(
                  width: 220,
                  height: 220,
                  child: Stack(alignment: Alignment.center, children: [
                    SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: _progress,
                          strokeWidth: 16,
                          backgroundColor: const Color(0xFFB3E5FC),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF00B4D8)),
                          strokeCap: StrokeCap.round,
                        )),
                    Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('$_percentDone%',
                          style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF003F5C))),
                      Text('of daily goal',
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey[500])),
                    ]),
                  ])),
              const SizedBox(height: 12),

              // INTAKE TEXT
              Text('$_currentIntake ml  /  $_dailyGoal ml',
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF003F5C))),
              Text('current          goal',
                  style: TextStyle(fontSize: 10, color: Colors.grey[400])),
              const SizedBox(height: 10),

              // MOTIVATION
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                    color: const Color(0xFFD0F1FA),
                    borderRadius: BorderRadius.circular(10)),
                child: Text(_motivationMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF0077B6),
                        fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 20),

              // QUICK ADD BUTTONS
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Quick Add:',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500))),
              const SizedBox(height: 8),
              Row(
                  children: [250, 500, 750]
                      .map((amount) => Expanded(
                              child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: OutlinedButton(
                              onPressed: () => _addWater(amount),
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                      color: Color(0xFF00B4D8), width: 1.5),
                                  backgroundColor: const Color(0xFFE8F8FD),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12)),
                              child: Text('$amount ml',
                                  style: const TextStyle(
                                      color: Color(0xFF00B4D8),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                            ),
                          )))
                      .toList()),
              const SizedBox(height: 10),

              // CUSTOM AMOUNT
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LogWaterScreen()));
                  if (result != null && result is int) _addWater(result);
                },
                child: const Text('+ Add custom amount',
                    style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF00B4D8),
                        decoration: TextDecoration.underline)),
              ),
              const SizedBox(height: 16),

              // RESET
              OutlinedButton(
                onPressed: _resetToday,
                style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFD0F1FA)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8)),
                child: Text('Reset Today',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              ),
              const SizedBox(height: 80),
            ]),
          )),
        ]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD0F1FA),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF00B4D8)),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.water_drop_outlined),
              selectedIcon: Icon(Icons.water_drop, color: Color(0xFF00B4D8)),
              label: 'Log'),
          NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart, color: Color(0xFF00B4D8)),
              label: 'History'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings, color: Color(0xFF00B4D8)),
              label: 'Settings'),
        ],
      ),
    );
  }
}
