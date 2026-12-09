// home_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'detail_screen.dart';
import 'notifications_screen.dart';
import 'personal_info_screen.dart';
import 'reports_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _username = 'User';
  List _habits = [];
  Map<String, String> selectedHabitsMap = {};
  Map<String, String> completedHabitsMap = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Color _getColorFromHex(String hexColor) {
    String cleanHex = hexColor.replaceAll('#', '');
    if (cleanHex.length == 6) {
      cleanHex = 'FF$cleanHex';
    }
    return Color(int.parse('0x$cleanHex'));
  }

  Color _getHabitColor(String title, Map<String, String> habitsMap, bool isDone) {
    final String? colorHex = habitsMap[title];
    if (colorHex != null && colorHex.isNotEmpty) {
      try {
        return _getColorFromHex(colorHex);
      } catch (e) {
        debugPrint('Error parsing color for $title: $e');
      }
    }
    return isDone ? Colors.green : const Color(0xFF1565C0);
  }

  void _rebuildHabitsListFromMaps() {
    final Map<String, dynamic> existingByTitle = {
      for (final item in _habits)
        if (item is Map && item['title'] != null) item['title'].toString(): item,
    };

    final List rebuilt = [];

    selectedHabitsMap.forEach((title, colorHex) {
      final prev = existingByTitle[title];
      rebuilt.add({
        'title': title,
        'category': prev?['category'] ?? 'Daily Routine',
        'description': prev?['description'] ?? 'Habit item: $title.',
        'duration': prev?['duration'] ?? '15 minutes',
        'colorHex': colorHex,
        'isDone': false,
      });
    });

    completedHabitsMap.forEach((title, colorHex) {
      final prev = existingByTitle[title];
      rebuilt.add({
        'title': title,
        'category': prev?['category'] ?? 'Daily Routine',
        'description': prev?['description'] ?? 'Habit item: $title.',
        'duration': prev?['duration'] ?? '15 minutes',
        'colorHex': colorHex,
        'isDone': true,
      });
    });

    _habits = rebuilt;
  }

  Future<void> _loadData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    final String? storedName = pref.getString('name');
    final String? storedUsername = pref.getString('username');
    final String? habitsJson = pref.getString('habits_list');

    Map<String, String> loadedSelectedMap = Map<String, String>.from(
      jsonDecode(pref.getString('selectedHabitsMap') ?? '{}'),
    );
    Map<String, String> loadedCompletedMap = Map<String, String>.from(
      jsonDecode(pref.getString('completedHabitsMap') ?? '{}'),
    );

    List legacyHabits = [];
    if (habitsJson != null) {
      legacyHabits = List.from(jsonDecode(habitsJson));
      if (loadedSelectedMap.isEmpty &&
          loadedCompletedMap.isEmpty &&
          legacyHabits.isNotEmpty) {
        for (final item in legacyHabits) {
          if (item is Map && item['title'] != null) {
            final String title = item['title'].toString();
            final String colorHex =
                (item['colorHex'] ?? Colors.blue.toARGB32().toRadixString(16))
                    .toString();
            final bool isDone = item['isDone'] == true;
            if (isDone) {
              loadedCompletedMap[title] = colorHex;
            } else {
              loadedSelectedMap[title] = colorHex;
            }
          }
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _username = (storedName != null && storedName.isNotEmpty)
          ? storedName
          : (storedUsername ?? 'User');
      _habits = legacyHabits;
      selectedHabitsMap = loadedSelectedMap;
      completedHabitsMap = loadedCompletedMap;
      _rebuildHabitsListFromMaps();
    });

    await _saveHabits();
  }

  Future<void> _saveHabits() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('selectedHabitsMap', jsonEncode(selectedHabitsMap));
    await pref.setString('completedHabitsMap', jsonEncode(completedHabitsMap));
    await pref.setString('habits_list', jsonEncode(_habits));
  }

  Future<void> _signOut() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool('isLoggedIn', false);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  Future<void> _toggleHabitStatus(int index) async {
    if (index < 0 || index >= _habits.length) return;
    final habit = _habits[index];
    final String title = (habit['title'] ?? '').toString();
    final bool currentlyDone = habit['isDone'] == true;
    final String colorHex = (habit['colorHex'] ??
            selectedHabitsMap[title] ??
            completedHabitsMap[title] ??
            Colors.blue.toARGB32().toRadixString(16))
        .toString();

    setState(() {
      if (currentlyDone) {
        completedHabitsMap.remove(title);
        selectedHabitsMap[title] = colorHex;
      } else {
        selectedHabitsMap.remove(title);
        completedHabitsMap[title] = colorHex;
      }
      _rebuildHabitsListFromMaps();
    });

    await _saveHabits();
  }

  Future<void> _deleteHabit(int index) async {
    if (index < 0 || index >= _habits.length) return;
    final habit = _habits[index];
    final String title = (habit['title'] ?? '').toString();

    setState(() {
      selectedHabitsMap.remove(title);
      completedHabitsMap.remove(title);
      _rebuildHabitsListFromMaps();
    });

    await _saveHabits();
  }

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<int, dynamic>> todoHabits = _habits
        .asMap()
        .entries
        .where((entry) => entry.value['isDone'] != true)
        .toList();

    final List<MapEntry<int, dynamic>> doneHabits = _habits
        .asMap()
        .entries
        .where((entry) => entry.value['isDone'] == true)
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: Text(
          'Hello, $_username!',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PersonalInfoScreen(),
                ),
              ).then((_) => _loadData());
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 160,
              color: const Color(0xFF1565C0),
              padding: const EdgeInsets.only(left: 20, top: 50),
              alignment: Alignment.topLeft,
              child: const Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configure'),
              onTap: () async {
                Navigator.pop(context);
                await Navigator.pushNamed(context, '/add_habit');
                _loadData();
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Personal Info'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PersonalInfoScreen(),
                  ),
                ).then((_) => _loadData());
              },
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('Reports'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ReportsScreen(),
                  ),
                ).then((_) => _loadData());
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationsScreen(),
                  ),
                ).then((_) => _loadData());
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Sign Out', style: TextStyle(color: Colors.red)),
              onTap: _signOut,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // To Do Section
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'To Do 📝',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: todoHabits.isEmpty
                        ? const Center(
                            child: Text(
                              'Use the + button to create some habits!',
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                          )
                        : ListView.builder(
                            itemCount: todoHabits.length,
                            itemBuilder: (context, i) {
                              final originalIndex = todoHabits[i].key;
                              final habit = todoHabits[i].value;
                              final String title =
                                  (habit['title'] ?? '').toString();
                              final Color iconColor = _getHabitColor(
                                title,
                                selectedHabitsMap,
                                false,
                              );

                              return Dismissible(
                                key: ValueKey('todo_${title}_$originalIndex'),
                                direction: DismissDirection.startToEnd,
                                background: Container(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.only(left: 20),
                                  color: Colors.green,
                                  child: const Icon(Icons.check,
                                      color: Colors.white),
                                ),
                                onDismissed: (_) =>
                                    _toggleHabitStatus(originalIndex),
                                child: Card(
                                  elevation: 2,
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.track_changes,
                                      color: iconColor,
                                    ),
                                    title: Text(
                                      title,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    subtitle: Text(
                                      '${habit['category'] ?? 'General'} • ${habit['duration'] ?? '10 mins'}',
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(
                                          Icons.check_box_outline_blank),
                                      onPressed: () =>
                                          _toggleHabitStatus(originalIndex),
                                    ),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailScreen(item: habit),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 1, thickness: 1),

          // Done Section
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.grey.shade50,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Done ✅🎉',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: doneHabits.isEmpty
                        ? const Center(
                            child: Text(
                              'Swipe right on an activity to mark as done.',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 15),
                            ),
                          )
                        : ListView.builder(
                            itemCount: doneHabits.length,
                            itemBuilder: (context, i) {
                              final originalIndex = doneHabits[i].key;
                              final habit = doneHabits[i].value;
                              final String title =
                                  (habit['title'] ?? '').toString();
                              final Color iconColor = _getHabitColor(
                                title,
                                completedHabitsMap,
                                true,
                              );

                              return Card(
                                color: Colors.green.shade50,
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: ListTile(
                                  leading: Icon(Icons.check_circle,
                                      color: iconColor),
                                  title: Text(
                                    title,
                                    style: const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.undo,
                                            color: Colors.blue),
                                        onPressed: () =>
                                            _toggleHabitStatus(originalIndex),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline,
                                            color: Colors.red),
                                        onPressed: () =>
                                            _deleteHabit(originalIndex),
                                      ),
                                    ],
                                  ),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DetailScreen(item: habit),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/add_habit');
          if (result == true || result == null) {
            _loadData();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}