import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:intern_bevis_kvarteret/Models/User.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final String baseUrl = 'https://api.kvarteret.no/api/DigitalInternkort';

  Future<bool> requestAccessToken(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/RequestAccessTokenOnEmail'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );

      if (response.statusCode == 200) {
        return true;
      } else if (response.statusCode == 404) {
        throw Exception('Email not found in the database');
      } else {
        throw Exception(
            'Failed to request access token: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<User?> getInternkortInformation(
      String email, String accessToken) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/GetInternkortInformation'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'accessToken': accessToken,
        }),
      );

      if (response.statusCode == 200) {
        log(response.body);
        return User.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        throw Exception('Invalid or expired access token');
      } else if (response.statusCode == 404) {
        throw Exception('User not found');
      } else {
        throw Exception(
            'Failed to fetch user information: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<void> saveAccessToken(String email, String accessToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('accessToken', accessToken);
  }

  Future<Map<String, String?>> getSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'email': prefs.getString('email'),
      'accessToken': prefs.getString('accessToken'),
    };
  }

  Future<void> clearCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('email');
    await prefs.remove('accessToken');
  }

  Future<void> saveDeepLinkToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('deep_link_token', token);
  }

  Future<String?> getDeepLinkToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('deep_link_token');
  }

  Future<void> clearDeepLinkToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('deep_link_token');
  }
}
