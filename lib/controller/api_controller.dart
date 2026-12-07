
import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:nimbus_api/constants/string_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiController {
  Future<String> _retrieveToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(Constants.tokenKey) ?? "";
  }

  Future<void> setToken({required String value}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(Constants.tokenKey, value);
  }

  Future<(int statusCode, String body)> get({
    required String url,
    bool isToken = false,
  }) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    if (isToken) {
      String token = await _retrieveToken();
      headers['Authorization'] = 'Bearer $token';
    }

    try {
      Uri uri = Uri.parse(url);

      var response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 15));

      print('GET URL: $url');
      print('GET STATUS: ${response.statusCode}');
      print('GET RESPONSE: ${response.body}');

      return (response.statusCode, response.body);
    } on TimeoutException {
      print('GET REQUEST TIMEOUT');
      return (408, 'Request timed out');
    } catch (e) {
      print('GET ERROR: $e');
      return (600, 'Something went wrong');
    }
  }

  Future<(int statusCode, String body)> post({
    required String url,
    dynamic body,
    bool isToken = false,
  }) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    if (isToken) {
      String token = await _retrieveToken();
      headers['Authorization'] = 'Bearer $token';
    }

    try {
      Uri uri = Uri.parse(url);
      var response = await http
          .post(
            uri,
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          ).timeout(const Duration(seconds: 15));

      print('POST URL: $url');
      print('POST STATUS: ${response.statusCode}');
      print('POST RESPONSE: ${response.body}');

      return (response.statusCode, response.body);
    } on TimeoutException {
      print('POST REQUEST TIMEOUT');
      return (408, 'Request timed out');
    } catch (e) {
      print('POST ERROR: $e');
      return (600, 'Something went wrong');
    }
  }
}
