import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginProvider extends ChangeNotifier{
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<bool> login({
    required String username,
   required String password,
}) async {
    _isLoading = true;
    notifyListeners();

    final url =
    Uri.parse(
        'http://142.93.214.133:3641/api/login'
    );
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type':
          'application/json'
        },
        body: json.encode({
          'username': username,
          'password': password,
        }),
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        print(responseData);

        return true;
  } else {
        return false;
      }
} catch (e) {
      print(e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
