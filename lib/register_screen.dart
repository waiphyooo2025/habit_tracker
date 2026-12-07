// register_screen.dart
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'country_list.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  double _age = 25;
  String _selectedCountry = 'Australia';

  final List<String> _countries = [
    'Australia',
    'Myanmar',
    'Singapore',
    'United States',
    'United Kingdom',
    'Japan',
  ];

  final List<String> _availableHabits = [
    'Wake Up Early',
    'Workout',
    'Drink Water',
    'Meditate',
    'Read a Book',
    'Practice Gratitude',
    'Sleep 8 Hours',
    'Eat Healthy',
    'Journal',
    'Walk 10,000 Steps',
  ];

  final Map<String, Color> _habitColors = {
    'Amber': Colors.amber,
    'Red Accent': Colors.redAccent,
    'Light Blue': Colors.lightBlue,
    'Light Green': Colors.lightGreen,
    'Purple Accent': Colors.purpleAccent,
    'Orange': Colors.orange,
    'Teal': Colors.teal,
    'Deep Purple': Colors.deepPurple,
  };

  final Set<String> _selectedHabits = {};

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  Future<void> _loadCountries() async {
    try {
      final List<String> countries = await fetchCountries();
      if (!mounted) return;
      setState(() {
        for (final country in countries) {
          if (!_countries.contains(country)) {
            _countries.add(country);
          }
        }
        if (_countries.isNotEmpty && !_countries.contains(_selectedCountry)) {
          _selectedCountry = _countries.first;
        }
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error fetching countries'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _toggleHabitSelection(String habit, bool selected) {
    setState(() {
      if (selected) {
        _selectedHabits.add(habit);
      } else {
        _selectedHabits.remove(habit);
      }
    });
  }

  // Form အချက်အလက် ပြည့်စုံမှု ရှိ/မရှိ စစ်ဆေးခြင်း
  bool _validateForm() {
    if (_nameController.text.trim().isEmpty ||
        _usernameController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Validation Error. Please fill in all fields.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return false;
    }
    return true;
  }

  // User data နှင့် ရွေးချယ်ထားသော Habit များကို Local Storage တွင် သိမ်းဆည်းခြင်း
  Future<void> _saveUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _nameController.text.trim());
    await prefs.setString('username', _usernameController.text.trim());
    await prefs.setString('password', _passwordController.text.trim());
    await prefs.setDouble('age', _age);
    await prefs.setString('country', _selectedCountry);

    // Assign random colors to selected habits for SharedPreferences map
    final Map<String, String> selectedHabitsMap = {};
    final Random random = Random();
    final List<String> colorKeys = _habitColors.keys.toList();

    for (final habit in _selectedHabits) {
      final Color randomColor =
          _habitColors[colorKeys[random.nextInt(colorKeys.length)]]!;
      selectedHabitsMap[habit] = randomColor.toARGB32().toRadixString(16);
    }

    await prefs.setString('selectedHabitsMap', jsonEncode(selectedHabitsMap));

    // ရွေးချယ်ထားသော Habit များကို Home Screen ၏ To Do list ထဲသို့ ထည့်သွင်းရန် ပြင်ဆင်ခြင်း
    final List initialHabits = _selectedHabits.map((habit) {
      return {
        'title': habit,
        'category': 'Daily Routine',
        'description': 'Starter habit selected during registration: $habit.',
        'duration': '15 minutes',
        'isDone': false,
      };
    }).toList();

    await prefs.setString('habits_list', jsonEncode(initialHabits));
  }

  Future<void> _handleRegister() async {
    if (_validateForm()) {
      await _saveUserData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registration successful! Please log in.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
        ),
        title: const Text(
          'Register',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name Input Field
            _buildTextField(
              controller: _nameController,
              hintText: 'Name',
              icon: Icons.person,
            ),
            const SizedBox(height: 14),

            // Username Input Field
            _buildTextField(
              controller: _usernameController,
              hintText: 'Username',
              icon: Icons.alternate_email,
            ),
            const SizedBox(height: 14),

            // Password Input Field
            _buildTextField(
              controller: _passwordController,
              hintText: 'Password',
              icon: Icons.lock,
              obscureText: true,
            ),
            const SizedBox(height: 18),

            // Age Slider
            Text(
              'Age: ${_age.toInt()}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            Slider(
              value: _age,
              min: 10,
              max: 90,
              activeColor: const Color(0xFF42A5F5),
              inactiveColor: Colors.white38,
              onChanged: (value) {
                setState(() {
                  _age = value;
                });
              },
            ),
            const SizedBox(height: 8),

            // Country Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCountry,
                  isExpanded: true,
                  icon: const Icon(
                    Icons.arrow_drop_down,
                    color: Color(0xFF1565C0),
                  ),
                  items: _countries.map((String country) {
                    return DropdownMenuItem<String>(
                      value: country,
                      child: Text(country, style: const TextStyle(fontSize: 16)),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedCountry = newValue;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Select Your Habits
            const Text(
              'Select Your Habits',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _availableHabits.map((habit) {
                final bool isSelected = _selectedHabits.contains(habit);
                return ChoiceChip(
                  label: Text(
                    habit,
                    style: TextStyle(
                      color: isSelected ? Colors.white : const Color(0xFF1565C0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: const Color(0xFF0D47A1),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: BorderSide(
                      color: isSelected ? Colors.white : Colors.transparent,
                    ),
                  ),
                  onSelected: (bool selected) {
                    _toggleHabitSelection(habit, selected);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 28),

            // Register Button
            Center(
              child: SizedBox(
                width: 240,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E88E5),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Register',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        prefixIcon: Icon(icon, color: const Color(0xFF1565C0)),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}