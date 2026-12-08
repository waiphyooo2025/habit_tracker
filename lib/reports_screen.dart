import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  Map<String, List<int>> _weeklyData = {};
  List<String> _selectedHabits = [];
  final List<String> _daysOfWeek = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  @override
  void initState() {
    super.initState();
    _loadWeeklyData();
  }

  Future<void> _loadWeeklyData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? selectedHabitsMapString = prefs.getString('selectedHabitsMap');

    if (selectedHabitsMapString != null && selectedHabitsMapString.isNotEmpty) {
      final Map<String, dynamic> selectedHabitsMap =
          jsonDecode(selectedHabitsMapString);
      _selectedHabits = selectedHabitsMap.keys.toList();
    } else {
      _selectedHabits = [];
    }

    if (_selectedHabits.isEmpty) {
      if (!mounted) return;
      setState(() {
        _weeklyData = {};
      });
      return;
    }

    String? storedData = prefs.getString('weeklyData');
    Map<String, dynamic> decodedData = {};

    if (storedData != null && storedData.isNotEmpty) {
      decodedData = Map<String, dynamic>.from(jsonDecode(storedData));
    }

    final Random random = Random();
    final Map<String, List<int>> updatedWeeklyData = {};
    bool needsSave = false;

    for (final String habit in _selectedHabits) {
      if (decodedData[habit] is List) {
        final List<int> existingDays = List<int>.from(decodedData[habit]);
        if (existingDays.length == 7) {
          updatedWeeklyData[habit] = existingDays;
          continue;
        }
      }
      updatedWeeklyData[habit] = List<int>.generate(
        7,
        (_) => random.nextBool() ? 1 : 0,
      );
      needsSave = true;
    }

    if (needsSave || storedData == null) {
      await prefs.setString('weeklyData', jsonEncode(updatedWeeklyData));
    }

    if (!mounted) return;
    setState(() {
      _weeklyData = updatedWeeklyData;
    });
  }

  List<DataColumn> _buildColumns() {
    return [
      const DataColumn(
        label: Text(
          'Habit',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      ..._daysOfWeek.map(
        (day) => DataColumn(
          label: Text(
            day,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ];
  }

  List<DataRow> _buildRows() {
    return _selectedHabits.map((habit) {
      final List<int> habitDays =
          _weeklyData[habit] ?? List<int>.filled(7, 0);

      return DataRow(
        cells: [
          DataCell(Text(habit)),
          ...List.generate(7, (index) {
            final bool isCompleted =
                index < habitDays.length && habitDays[index] == 1;
            return DataCell(
              Icon(
                isCompleted ? Icons.check_circle : Icons.cancel,
                color: isCompleted ? Colors.green : Colors.red,
              ),
            );
          }),
        ],
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Weekly Report',
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _weeklyData.isEmpty
          ? const Center(
              child: Text(
                'No data available. Please configure habits first.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(
                  columns: _buildColumns(),
                  rows: _buildRows(),
                ),
              ),
            ),
    );
  }
}