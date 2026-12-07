// lib/country_list.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

const List<String> fallbackCountries = [
  'Myanmar',
  'Singapore',
  'United States',
  'United Kingdom',
  'Canada',
  'Japan',
  'Australia',
  'Germany',
  'France',
  'India',
];

Future<List<String>> fetchCountries() async {
  try {
    final response = await http.get(
      Uri.parse('https://restcountries.com/v3.1/all'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> countriesJson = json.decode(response.body) as List<dynamic>;
      final List<String> countryList = countriesJson
          .map((country) => country['name']?['common']?.toString() ?? '')
          .where((name) => name.isNotEmpty)
          .toList();

      countryList.sort();
      return countryList.isNotEmpty ? countryList : fallbackCountries;
    } else {
      throw Exception('Failed to load countries (Status: ${response.statusCode})');
    }
  } catch (e) {
    // API call fail ဖြစ်လျှင်လည်း dropdown ဆက်အလုပ်လုပ်နိုင်ရန် fallback ပြန်ပေးသည်
    return fallbackCountries;
  }
}